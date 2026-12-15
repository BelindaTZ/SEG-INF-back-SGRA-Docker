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

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict cXQt8Gz3Gzp9CIx3SKcZkqcJF2lhcmhCf0zGy3MNRZztQcJigMAYVPUf2VZS50i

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
-- Name: fn_sl_info_usuario_carga(character varying); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) RETURNS TABLE(existe_usuario boolean, id_usuario integer, nombres_actuales character varying, es_estudiante boolean, id_estudiante integer, es_docente boolean, id_docente integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        CASE WHEN u.idusuario IS NOT NULL THEN true ELSE false END,
        u.idusuario,
        (u.nombres || ' ' || u.apellidos)::varchar,
        CASE WHEN e.idestudiante IS NOT NULL THEN true ELSE false END,
        e.idestudiante,
        CASE WHEN d.iddocente IS NOT NULL THEN true ELSE false END,
        d.iddocente
    FROM general.tbusuarios u
    LEFT JOIN academico.tbestudiantes e ON u.idusuario = e.idusuario AND e.estado = true
    LEFT JOIN academico.tbdocentes d ON u.idusuario = d.idusuario AND d.estado = true
    WHERE u.identificador = p_identificador;
END;
$$;


ALTER FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict cXQt8Gz3Gzp9CIx3SKcZkqcJF2lhcmhCf0zGy3MNRZztQcJigMAYVPUf2VZS50i

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict k53Swszwg95Cnf4dEqb68s8HeOnQ8EIVHKC0CeCMBF1uNCewvbbFqNaG4NHGvaJ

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
-- Name: fn_tg_auditoriadatos_tbareasacademicas(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbareasacademicas() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombre       != OLD.nombre)      OR
           (NEW.abreviatura  != OLD.abreviatura) OR
           (NEW.ubicacion    != OLD.ubicacion)   OR
           (NEW.estado       != OLD.estado)      OR
           (NEW.idinstitucion IS DISTINCT FROM OLD.idinstitucion) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idareaacademica,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idareaacademica',
                    to_jsonb(OLD) - 'idareaacademica');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idareaacademica,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idareaacademica', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idareaacademica,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idareaacademica');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbareasacademicas() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbasignaturacarreras(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbasignaturacarreras() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado       != OLD.estado) OR
           (NEW.idcarrera    IS DISTINCT FROM OLD.idcarrera) OR
           (NEW.idasignatura IS DISTINCT FROM OLD.idasignatura) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idasignaturacarrera,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idasignaturacarrera',
                    to_jsonb(OLD) - 'idasignaturacarrera');
        END IF;
        RETURN NEW;
    END IF;

    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idasignaturacarrera,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idasignaturacarrera', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idasignaturacarrera,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idasignaturacarrera');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbasignaturacarreras() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbasignaturas(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbasignaturas() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.asignatura != OLD.asignatura) OR
           (NEW.semestre   != OLD.semestre)   OR
           (NEW.estado     != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idasignatura,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idasignatura',
                    to_jsonb(OLD) - 'idasignatura');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idasignatura,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idasignatura', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idasignatura,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idasignatura');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbasignaturas() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbcarreras(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbcarreras() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombrecarrera  != OLD.nombrecarrera)  OR
           (NEW.semestres      != OLD.semestres)       OR
           (NEW.estado         != OLD.estado)          OR
           (NEW.idareaacademica IS DISTINCT FROM OLD.idareaacademica) OR
           (NEW.idmodalidad    IS DISTINCT FROM OLD.idmodalidad) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idcarrera,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idcarrera',
                    to_jsonb(OLD) - 'idcarrera');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idcarrera,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idcarrera', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idcarrera,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idcarrera');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbcarreras() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbclases(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbclases() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado       != OLD.estado) OR
           (NEW.idparalelo   IS DISTINCT FROM OLD.idparalelo)  OR
           (NEW.idperiodo    IS DISTINCT FROM OLD.idperiodo)   OR
           (NEW.idasignatura IS DISTINCT FROM OLD.idasignatura) OR
           (NEW.iddocente    IS DISTINCT FROM OLD.iddocente) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idclase,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idclase',
                    to_jsonb(OLD) - 'idclase');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idclase,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idclase', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idclase,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idclase');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbclases() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbdetallematricula(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbdetallematricula() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado       != OLD.estado) OR
           (NEW.idparalelo   IS DISTINCT FROM OLD.idparalelo)  OR
           (NEW.idmatricula  IS DISTINCT FROM OLD.idmatricula) OR
           (NEW.idasignatura IS DISTINCT FROM OLD.idasignatura) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.iddetallematricula,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'iddetallematricula',
                    to_jsonb(OLD) - 'iddetallematricula');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.iddetallematricula,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'iddetallematricula', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.iddetallematricula,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'iddetallematricula');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbdetallematricula() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbdocentes(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbdocentes() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado    != OLD.estado) OR
           (NEW.idusuario IS DISTINCT FROM OLD.idusuario) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.iddocente,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'iddocente',
                    to_jsonb(OLD) - 'iddocente');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.iddocente,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'iddocente');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbdocentes() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbestudiantes(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbestudiantes() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado  != OLD.estado) OR
           (NEW.idcarrera IS DISTINCT FROM OLD.idcarrera) OR
           (NEW.idusuario IS DISTINCT FROM OLD.idusuario) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idestudiante,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idestudiante',
                    to_jsonb(OLD) - 'idestudiante');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idestudiante,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idestudiante', null);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idestudiante,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idestudiante');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbestudiantes() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbmatriculas(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbmatriculas() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.fechainscripcion != OLD.fechainscripcion) OR
           (NEW.estado           != OLD.estado)           OR
           (NEW.idperiodo   IS DISTINCT FROM OLD.idperiodo)   OR
           (NEW.idestudiante IS DISTINCT FROM OLD.idestudiante) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idmatricula,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idmatricula',
                    to_jsonb(OLD) - 'idmatricula');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idmatricula,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idmatricula', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idmatricula,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idmatricula');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbmatriculas() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbmodalidades(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbmodalidades() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.modalidad != OLD.modalidad) OR
           (NEW.estado    != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idmodalidad,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idmodalidad',
                    to_jsonb(OLD) - 'idmodalidad');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idmodalidad,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idmodalidad', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idmodalidad,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idmodalidad');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbmodalidades() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbparalelos(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbparalelos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.paralelo != OLD.paralelo) OR
           (NEW.estado   != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idparalelo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idparalelo',
                    to_jsonb(OLD) - 'idparalelo');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idparalelo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idparalelo', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idparalelo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idparalelo');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbparalelos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbperiodos(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_auditoriadatos_tbperiodos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.periodo      != OLD.periodo)      OR
           (NEW.fechainicio  != OLD.fechainicio)  OR
           (NEW.fechafin     != OLD.fechafin)     OR
           (NEW.estado       != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idperiodo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idperiodo',
                    to_jsonb(OLD) - 'idperiodo');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idperiodo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idperiodo', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idperiodo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idperiodo');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION academico.fn_tg_auditoriadatos_tbperiodos() OWNER TO sgra_backup;

--
-- Name: fn_tg_validar_eliminacion_periodo(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_tg_validar_eliminacion_periodo() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_total_matriculas integer;
BEGIN
    -- Verificamos si el periodo tiene alumnos matriculados activos
    SELECT count(*) INTO v_total_matriculas
    FROM academico.tbmatriculas 
    WHERE idperiodo = OLD.idperiodo AND estado = true;

    -- Si hay matrículas, validamos qué acción intentan hacer
    IF v_total_matriculas > 0 THEN
        -- Si es un borrado lógico (UPDATE cambiando estado a false)
        IF TG_OP = 'UPDATE' AND NEW.estado = false THEN
            RAISE EXCEPTION 'Acción denegada: No se puede desactivar el periodo "%" porque tiene % estudiantes matriculados.', OLD.periodo, v_total_matriculas;
            
        -- Si es un borrado físico (DELETE)
        ELSIF TG_OP = 'DELETE' THEN
            RAISE EXCEPTION 'Acción denegada: No se puede eliminar el periodo "%" porque tiene % estudiantes matriculados.', OLD.periodo, v_total_matriculas;
        END IF;
    END IF;

    -- Retornamos el registro correspondiente según la operación
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    
    RETURN NEW;
END;
$$;


ALTER FUNCTION academico.fn_tg_validar_eliminacion_periodo() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict k53Swszwg95Cnf4dEqb68s8HeOnQ8EIVHKC0CeCMBF1uNCewvbbFqNaG4NHGvaJ

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict z9ETkQZdkQ3fneg2JLlk106giIzXEUbTeHQJVqciC464vGqM8xdvya2n6JKthPR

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
-- Name: fn_vlboolean_docente_clase_asignada(character varying, integer, integer, integer); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_existe integer;
BEGIN
    SELECT count(*) INTO v_existe
    FROM academico.tbclases c
    JOIN academico.tbdocentes d ON c.iddocente = d.iddocente
    JOIN general.tbusuarios u ON d.idusuario = u.idusuario
    WHERE u.identificador = p_identificador
      AND c.idasignatura = p_id_asignatura
      AND c.idperiodo = p_id_periodo
      AND c.idparalelo = p_id_paralelo
      AND c.estado = true;

    IF v_existe > 0 THEN
        RETURN true; -- Ya tiene la clase asignada
    ELSE
        RETURN false; -- Está libre para asignar
    END IF;
END;
$$;


ALTER FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict z9ETkQZdkQ3fneg2JLlk106giIzXEUbTeHQJVqciC464vGqM8xdvya2n6JKthPR

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 6Gz9eanirSpAIiOjibIyn5YrVWfZIKHxtEmuXZzdRaB2UrM7QWnxSZf2XKHylRN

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
-- Name: fn_vlboolean_estudiante_matriculado(character varying, integer); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_existe integer;
BEGIN
    SELECT count(*) INTO v_existe
    FROM academico.tbmatriculas m
    JOIN academico.tbestudiantes e ON m.idestudiante = e.idestudiante
    JOIN general.tbusuarios u ON e.idusuario = u.idusuario
    WHERE u.identificador = p_identificador
      AND m.idperiodo = p_id_periodo
      AND m.estado = true;

    IF v_existe > 0 THEN
        RETURN true; -- Ya está matriculado
    ELSE
        RETURN false; -- Está limpio para matricular
    END IF;
END;
$$;


ALTER FUNCTION academico.fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 6Gz9eanirSpAIiOjibIyn5YrVWfZIKHxtEmuXZzdRaB2UrM7QWnxSZf2XKHylRN

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict oZbmKMGVqgwjDBMob6RU0DIYKGqkL4gGDJDmSw4IaqxW2dPETTiOg3me8LGAK1d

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
-- Name: fn_vlinteger_existe_asignatura_periodo(character varying, integer); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idasignatura integer;
BEGIN
    SELECT a.idasignatura INTO v_idasignatura
    FROM academico.tbasignaturas a
    JOIN academico.tbasignaturacarreras ac ON a.idasignatura = ac.idasignatura
    WHERE ac.idcarrera = p_id_carrera
      AND lower(a.asignatura) = lower(p_nombre_asignatura)
      AND a.estado = true
    LIMIT 1;
    
    RETURN v_idasignatura;
END;
$$;


ALTER FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict oZbmKMGVqgwjDBMob6RU0DIYKGqkL4gGDJDmSw4IaqxW2dPETTiOg3me8LGAK1d

-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ntqPNObFz2eg4tM8caZ7bne4FieAfGDLnhK9IhFPHvjeTYXvP6IhkfaWXRyuWFw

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
-- Name: fn_vlinteger_id_paralelo(character varying); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idparalelo integer;
BEGIN
    -- Buscamos el ID (ej: Paralelo 'A' -> ID 1)
    SELECT idparalelo INTO v_idparalelo
    FROM academico.tbparalelos
    WHERE trim(upper(paralelo)) = trim(upper(p_nombre_paralelo))
      AND estado = true
    LIMIT 1;
    
    RETURN v_idparalelo; -- Retorna NULL si no existe (Error de formato en Excel)
END;
$$;


ALTER FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ntqPNObFz2eg4tM8caZ7bne4FieAfGDLnhK9IhFPHvjeTYXvP6IhkfaWXRyuWFw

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

-- funciones; esquema: general
--
-- PostgreSQL database dump
--

\restrict ngI5bKpGif85FKDTNQmyjKqixZT7ZdKYJlzmFXgXSwaVU1EX0hv7ksmfOryUTSO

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
-- Name: fn_tg_auditoriadatos_tbcanalesnotificaciones(); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_tg_auditoriadatos_tbcanalesnotificaciones() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombrecanal != OLD.nombrecanal) OR
           (NEW.estado      != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idcanalnotificacion,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idcanalnotificacion',
                    to_jsonb(OLD) - 'idcanalnotificacion');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idcanalnotificacion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idcanalnotificacion', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idcanalnotificacion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idcanalnotificacion');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION general.fn_tg_auditoriadatos_tbcanalesnotificaciones() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbgeneros(); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_tg_auditoriadatos_tbgeneros() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombregenero != OLD.nombregenero) OR
           (NEW.estado       != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idgenero,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idgenero',
                    to_jsonb(OLD) - 'idgenero');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idgenero,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idgenero', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idgenero,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idgenero');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION general.fn_tg_auditoriadatos_tbgeneros() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbinstituciones(); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_tg_auditoriadatos_tbinstituciones() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombreinstitucion != OLD.nombreinstitucion) OR
           (NEW.estado            != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idinstitucion,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idinstitucion',
                    to_jsonb(OLD) - 'idinstitucion');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idinstitucion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idinstitucion', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idinstitucion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idinstitucion');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION general.fn_tg_auditoriadatos_tbinstituciones() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbusuarios(); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_tg_auditoriadatos_tbusuarios() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.correo        != OLD.correo)       OR
           (NEW.nombres       != OLD.nombres)      OR
           (NEW.apellidos     != OLD.apellidos)    OR
           (NEW.identificador != OLD.identificador) OR
           (NEW.telefono      IS DISTINCT FROM OLD.telefono) OR
           (NEW.idgenero      IS DISTINCT FROM OLD.idgenero) OR
           (NEW.idinstitucion IS DISTINCT FROM OLD.idinstitucion) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idusuario,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idusuario',
                    to_jsonb(OLD) - 'idusuario');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idusuario,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idusuario');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION general.fn_tg_auditoriadatos_tbusuarios() OWNER TO sgra_backup;

--
-- Name: fn_vlboolean_disponibilidad_correo(character varying, character varying); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_coincidencias integer;
BEGIN
    -- Contamos cuántos usuarios TIENEN ese correo PERO NO tienen la cédula actual
    SELECT count(*) 
    INTO v_coincidencias
    FROM general.tbusuarios
    WHERE correo = p_correo
      AND identificador <> p_identificador_actual;

    -- Si hay coincidencias (mayor a 0), el correo NO está disponible (retorna false)
    IF v_coincidencias > 0 THEN
        RETURN false; 
    ELSE
        RETURN true;
    END IF;
END;
$$;


ALTER FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ngI5bKpGif85FKDTNQmyjKqixZT7ZdKYJlzmFXgXSwaVU1EX0hv7ksmfOryUTSO

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ff6wIVjqaPZ0cEBZpgljWh0AfFdCEJtiZc91WnKQmDajlMeP5oIuukeFJWm3eKC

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
-- Name: fn_get_coordinacion_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_coordinacion_chat_context(p_periodo_id integer) RETURNS json
    LANGUAGE plpgsql
    AS $$                                                 
  DECLARE                                                                                                                                                                                               
      v_periodo_nombre        TEXT;                         
      v_kpis                  RECORD;                                                                                                                                                                   
      v_asistencia            RECORD;                                                                                                                                                                   
      v_mas_antigua           RECORD;                                                                                                                                                                   
      v_pendientes_viejas     BIGINT;                                                                                                                                                                   
      v_top_materias          JSON;                                                                                                                                                                     
      v_sin_confirmar         BIGINT;                                                                                                                                                                   
      v_espacios_disp         BIGINT;                                                                                                                                                                   
      v_espacios_total        BIGINT;                                                                                                                                                                   
      v_top_docentes          JSON;                                                                                                                                                                     
      v_sesiones_proximas     BIGINT;                       
      v_solicitudes_cubiertas BIGINT;                                                                                                                                                                   
      v_total_solicitudes     BIGINT;                                                                                                                                                                   
      v_promedio_dias_prog    NUMERIC;                                                                                                                                                                  
      v_estudiantes_recurrentes JSON;                                                                                                                                                                   
      v_tasa_realizacion        JSON;                                                                                                                                                                   
      v_motivos_frecuentes      JSON;                                                                                                                                                                   
      v_periodo_anterior_id     INTEGER;                                                                                                                                                                
      v_periodo_anterior_nombre TEXT;                                                                                                                                                                   
      -- Variables individuales en lugar de RECORD para el período anterior                                                                                                                             
      v_ant_total_solicitudes   BIGINT := 0;                                                                                                                                                            
      v_ant_pendientes          BIGINT := 0;                                                                                                                                                            
      v_ant_gestionadas         BIGINT := 0;                                                                                                                                                            
  BEGIN                                                                                                                                                                                                 
      SELECT periodo                                                                                                                                                                                    
      INTO v_periodo_nombre                                                                                                                                                                             
      FROM academico.tbperiodos                                                                                                                                                                         
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT total_solicitudes, pendientes, gestionadas                                                                                                                                                 
      INTO v_kpis                                                                                                                                                                                       
      FROM reforzamiento.vw_dashboard_kpis_solicitudes                                                                                                                                                  
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT porcentaje_asistencia, tasa_inasistencia,                                                                                                                                                  
             total_sesiones_registradas, total_asistencias, total_inasistencias                                                                                                                         
      INTO v_asistencia                                                                                                                                                                                 
      FROM reforzamiento.vw_dashboard_asistencia                                                                                                                                                        
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER AS dias,                                                                                                                              
          a.asignatura,                                                                                                                                                                                 
          u.nombres || ' ' || u.apellidos AS estudiante     
      INTO v_mas_antigua                                                                                                                                                                                
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      JOIN academico.tbasignaturas a                                                                                                                                                                    
          ON a.idasignatura = sr.idasignatura                                                                                                                                                           
      JOIN academico.tbestudiantes e                                                                                                                                                                    
          ON e.idestudiante = sr.idestudiante                                                                                                                                                           
      JOIN general.tbusuarios u                                                                                                                                                                         
          ON u.idusuario = e.idusuario                                                                                                                                                                  
      JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                              
          ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                               
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                            
      ORDER BY sr.fechahoracreacion ASC                                                                                                                                                                 
      LIMIT 1;                                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COUNT(*)                                                                                                                                                                                   
      INTO v_pendientes_viejas                              
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                              
          ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                               
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                            
        AND EXTRACT(DAY FROM NOW() - sr.fechahoracreacion) > 5;                                                                                                                                         
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t), '[]'::JSON)                                                                                                                                                          
      INTO v_top_materias                                                                                                                                                                               
      FROM (                                                                                                                                                                                            
          SELECT asignatura, total_materia, pendientes, gestionadas                                                                                                                                     
          FROM reforzamiento.vw_dashboard_solicitudes_materia                                                                                                                                           
          WHERE idperiodo = p_periodo_id                                                                                                                                                                
          ORDER BY total_materia DESC                                                                                                                                                                   
          LIMIT 3                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT COUNT(*)                                                                                                                                                                                   
      INTO v_sin_confirmar                                                                                                                                                                              
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbestadosrefuerzosprogramados est                                                                                                                                              
          ON est.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado                                                                                                                             
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.estadorefuerzoprogramado)) LIKE '%programado%'                                                                                                                               
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          COUNT(*) FILTER (WHERE disponibilidad = 'D'),                                                                                                                                                 
          COUNT(*)                                                                                                                                                                                      
      INTO v_espacios_disp, v_espacios_total                                                                                                                                                            
      FROM reforzamiento.tbareastrabajos;                                                                                                                                                               
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.pendientes DESC), '[]'::JSON)                                                                                                                               
      INTO v_top_docentes                                                                                                                                                                               
      FROM (                                                                                                                                                                                            
          SELECT                                            
              u.nombres || ' ' || u.apellidos                    AS docente,                                                                                                                            
              a.asignatura,                                                                                                                                                                             
              COUNT(*)                                            AS pendientes,                                                                                                                        
              COUNT(*) FILTER (                                                                                                                                                                         
                  WHERE EXTRACT(DAY FROM NOW() - sr.fechahoracreacion) > 5                                                                                                                              
              )                                                   AS pendientesMasDe5Dias                                                                                                               
          FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                  
          JOIN academico.tbdocentes d                                                                                                                                                                   
              ON d.iddocente = sr.iddocente                                                                                                                                                             
          JOIN general.tbusuarios u                                                                                                                                                                     
              ON u.idusuario = d.idusuario                                                                                                                                                              
          JOIN academico.tbasignaturas a                                                                                                                                                                
              ON a.idasignatura = sr.idasignatura                                                                                                                                                       
          JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                          
              ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                           
          WHERE sr.idperiodo = p_periodo_id                                                                                                                                                             
            AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                        
          GROUP BY d.iddocente, u.nombres, u.apellidos, a.asignatura                                                                                                                                    
          ORDER BY pendientes DESC                                                                                                                                                                      
          LIMIT 3                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)                                                                                                                                                    
      INTO v_sesiones_proximas                              
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true                                                                                                                                                                           
        AND rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days';                                                                                                       
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          COUNT(DISTINCT det.idsolicitudrefuerzo),                                                                                                                                                      
          COUNT(DISTINCT sr.idsolicitudrefuerzo)                                                                                                                                                        
      INTO v_solicitudes_cubiertas, v_total_solicitudes                                                                                                                                                 
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                        
          ON det.idsolicitudrefuerzo = sr.idsolicitudrefuerzo AND det.estado = true                                                                                                                     
      WHERE sr.idperiodo = p_periodo_id;                                                                                                                                                                
                                                                                                                                                                                                        
      SELECT ROUND(AVG(                                                                                                                                                                                 
          EXTRACT(DAY FROM rp.fechaprogramadarefuerzo::TIMESTAMP - sr.fechahoracreacion)                                                                                                                
      ), 1)                                                                                                                                                                                             
      INTO v_promedio_dias_prog                                                                                                                                                                         
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.solicitudes DESC), '[]'::JSON)                                                                                                                              
      INTO v_estudiantes_recurrentes                                                                                                                                                                    
      FROM (                                                                                                                                                                                            
          SELECT                                                                                                                                                                                        
              u.nombres || ' ' || u.apellidos  AS estudiante,                                                                                                                                           
              a.asignatura,                                                                                                                                                                             
              COUNT(*)                          AS solicitudes                                                                                                                                          
          FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                  
          JOIN academico.tbestudiantes e  ON e.idestudiante = sr.idestudiante                                                                                                                           
          JOIN general.tbusuarios u       ON u.idusuario    = e.idusuario                                                                                                                               
          JOIN academico.tbasignaturas a  ON a.idasignatura = sr.idasignatura                                                                                                                           
          WHERE sr.idperiodo = p_periodo_id                                                                                                                                                             
          GROUP BY e.idestudiante, u.nombres, u.apellidos, a.idasignatura, a.asignatura                                                                                                                 
          HAVING COUNT(*) >= 2                                                                                                                                                                          
          ORDER BY solicitudes DESC                                                                                                                                                                     
          LIMIT 5                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT JSON_BUILD_OBJECT(                                                                                                                                                                         
          'finalizadas',   COUNT(*) FILTER (WHERE rr.estado = 'F'),
          'enProceso',     COUNT(*) FILTER (WHERE rr.estado = 'E'),                                                                                                                                     
          'interrumpidas', COUNT(*) FILTER (WHERE rr.estado = 'I'),                                                                                                                                     
          'total',         COUNT(*)                                                                                                                                                                     
      )                                                                                                                                                                                                 
      INTO v_tasa_realizacion                                                                                                                                                                           
      FROM reforzamiento.tbrefuerzosrealizados rr                                                                                                                                                       
      JOIN reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
          ON rp.idrefuerzoprogramado = rr.idrefuerzoprogramado                                                                                                                                          
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.frecuencia DESC), '[]'::JSON)                                                                                                                               
      INTO v_motivos_frecuentes                                                                                                                                                                         
      FROM (                                                                                                                                                                                            
          SELECT TRIM(motivo) AS motivo, COUNT(*) AS frecuencia                                                                                                                                         
          FROM reforzamiento.tbsolicitudesrefuerzos                                                                                                                                                     
          WHERE idperiodo = p_periodo_id                                                                                                                                                                
            AND motivo IS NOT NULL                                                                                                                                                                      
            AND TRIM(motivo) <> ''                                                                                                                                                                      
          GROUP BY TRIM(motivo)                                                                                                                                                                         
          ORDER BY frecuencia DESC                                                                                                                                                                      
          LIMIT 5                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT idperiodo, periodo                                                                                                                                                                         
      INTO v_periodo_anterior_id, v_periodo_anterior_nombre 
      FROM academico.tbperiodos                                                                                                                                                                         
      WHERE idperiodo < p_periodo_id                                                                                                                                                                    
      ORDER BY idperiodo DESC                                                                                                                                                                           
      LIMIT 1;                                                                                                                                                                                          
                                                                                                                                                                                                        
      IF v_periodo_anterior_id IS NOT NULL THEN                                                                                                                                                         
          SELECT total_solicitudes, pendientes, gestionadas 
          INTO v_ant_total_solicitudes, v_ant_pendientes, v_ant_gestionadas                                                                                                                             
          FROM reforzamiento.vw_dashboard_kpis_solicitudes                                                                                                                                              
          WHERE idperiodo = v_periodo_anterior_id;                                                                                                                                                      
      END IF;                                                                                                                                                                                           
                                                                                                                                                                                                        
      RETURN JSON_BUILD_OBJECT(                                                                                                                                                                         
          'periodo', COALESCE(v_periodo_nombre, 'No disponible'),                                                                                                                                       
          'solicitudes', JSON_BUILD_OBJECT(                                                                                                                                                             
              'total',       COALESCE(v_kpis.total_solicitudes, 0),                                                                                                                                     
              'pendientes',  COALESCE(v_kpis.pendientes, 0),                                                                                                                                            
              'gestionadas', COALESCE(v_kpis.gestionadas, 0),                                                                                                                                           
              'enProceso',   GREATEST(                                                                                                                                                                  
                                 COALESCE(v_kpis.total_solicitudes, 0)                                                                                                                                  
                               - COALESCE(v_kpis.pendientes, 0)                                                                                                                                         
                               - COALESCE(v_kpis.gestionadas, 0),                                                                                                                                       
                             0),                                                                                                                                                                        
              'masAntigua', JSON_BUILD_OBJECT(                                                                                                                                                          
                  'diasSinGestion', COALESCE(v_mas_antigua.dias, 0),                                                                                                                                    
                  'materia',        COALESCE(v_mas_antigua.asignatura, 'N/A'),                                                                                                                          
                  'estudiante',     COALESCE(v_mas_antigua.estudiante, 'N/A')                                                                                                                           
              ),                                                                                                                                                                                        
              'pendientesMasDe5Dias', COALESCE(v_pendientes_viejas, 0)                                                                                                                                  
          ),                                                                                                                                                                                            
          'asistencia', JSON_BUILD_OBJECT(                                                                                                                                                              
              'porcentaje',         COALESCE(v_asistencia.porcentaje_asistencia, 0),                                                                                                                    
              'tasaInasistencia',   COALESCE(v_asistencia.tasa_inasistencia, 0),                                                                                                                        
              'totalSesiones',      COALESCE(v_asistencia.total_sesiones_registradas, 0),                                                                                                               
              'totalAsistencias',   COALESCE(v_asistencia.total_asistencias, 0),                                                                                                                        
              'totalInasistencias', COALESCE(v_asistencia.total_inasistencias, 0)                                                                                                                       
          ),                                                                                                                                                                                            
          'topMaterias',          COALESCE(v_top_materias, '[]'::JSON),                                                                                                                                 
          'sesionesSinConfirmar', COALESCE(v_sin_confirmar, 0),                                                                                                                                         
          'espaciosFisicos', JSON_BUILD_OBJECT(                                                                                                                                                         
              'disponibles', COALESCE(v_espacios_disp, 0),                                                                                                                                              
              'total',       COALESCE(v_espacios_total, 0)                                                                                                                                              
          ),                                                                                                                                                                                            
          'topDocentesPendientes', COALESCE(v_top_docentes, '[]'::JSON),                                                                                                                                
          'sesionesProximas7Dias', COALESCE(v_sesiones_proximas, 0),                                                                                                                                    
          'cobertura', JSON_BUILD_OBJECT(                                                                                                                                                               
              'solicitudesConSesion', COALESCE(v_solicitudes_cubiertas, 0),                                                                                                                             
              'totalSolicitudes',     COALESCE(v_total_solicitudes, 0),                                                                                                                                 
              'porcentaje', CASE                                                                                                                                                                        
                  WHEN COALESCE(v_total_solicitudes, 0) = 0 THEN 0                                                                                                                                      
                  ELSE ROUND(v_solicitudes_cubiertas::NUMERIC / v_total_solicitudes * 100, 1)                                                                                                           
              END                                                                                                                                                                                       
          ),                                                                                                                                                                                            
          'promedioDiasParaProgramar', COALESCE(v_promedio_dias_prog, 0),                                                                                                                               
          'estudiantesRecurrentes',   COALESCE(v_estudiantes_recurrentes, '[]'::JSON),                                                                                                                  
          'tasaRealizacion',          COALESCE(v_tasa_realizacion, JSON_BUILD_OBJECT(                                                                                                                   
                                          'finalizadas', 0, 'enProceso', 0, 'interrumpidas', 0, 'total', 0                                                                                              
                                      )),                                                                                                                                                               
          'motivosFrecuentes',        COALESCE(v_motivos_frecuentes, '[]'::JSON),                                                                                                                       
          'periodoAnterior', JSON_BUILD_OBJECT(                                                                                                                                                         
              'nombre',      COALESCE(v_periodo_anterior_nombre, 'N/A'),                                                                                                                                
              'total',       COALESCE(v_ant_total_solicitudes, 0),                                                                                                                                      
              'pendientes',  COALESCE(v_ant_pendientes, 0),                                                                                                                                             
              'gestionadas', COALESCE(v_ant_gestionadas, 0)                                                                                                                                             
          )                                                                                                                                                                                             
      );                                                                                                                                                                                                
  END;                                                                                                                                                                                                  
  $$;


ALTER FUNCTION reforzamiento.fn_get_coordinacion_chat_context(p_periodo_id integer) OWNER TO sgra_backup;

--
-- Name: fn_get_docente_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_docente_chat_context(p_user_id integer) RETURNS json
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id   INT;
    v_periodo_id   INT;
    v_docente_name TEXT;
BEGIN
    -- Resolver el docente desde el usuario autenticado
    SELECT d.iddocente,
           u.nombres || ' ' || u.apellidos
    INTO   v_docente_id, v_docente_name
    FROM   academico.tbdocentes d
    JOIN   general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE  d.idusuario = p_user_id
      AND  d.estado = true;

    IF v_docente_id IS NULL THEN
        RETURN '{}'::JSON;
    END IF;

    -- Período académico activo
    v_periodo_id := academico.fn_sl_id_periodo_activo();

    IF v_periodo_id IS NULL THEN
        RETURN JSON_BUILD_OBJECT(
            'docente', v_docente_name,
            'periodo', 'Sin período activo'
        );
    END IF;

    RETURN JSON_BUILD_OBJECT(

        -- ── Identidad ──────────────────────────────────────────────────────────
        'docente', v_docente_name,

        'periodo', (
            SELECT p.periodo
            FROM   academico.tbperiodos p
            WHERE  p.idperiodo = v_periodo_id
        ),

        -- ── Materias que imparte en el período ─────────────────────────────────
        'materias', (
            SELECT COALESCE(
                JSON_AGG(DISTINCT a.asignatura ORDER BY a.asignatura),
                '[]'::JSON
            )
            FROM  academico.tbclases c
            JOIN  academico.tbasignaturas a ON a.idasignatura = c.idasignatura
            WHERE c.iddocente  = v_docente_id
              AND c.idperiodo  = v_periodo_id
              AND c.estado     = true
        ),

        -- ── Solicitudes de refuerzo asignadas al docente ────────────────────────
        'solicitudes', (
            SELECT JSON_BUILD_OBJECT(
                'total',       COUNT(*),
                'pendientes',  COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('pendiente', 'en revisión', 'revision', 'en revision')
                               ),
                'aceptadas',   COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('aceptada', 'aceptado', 'en sesión', 'en sesion')
                               ),
                'finalizadas', COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('finalizada', 'finalizado', 'completada', 'completado')
                               ),
                'canceladas',  COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('cancelada', 'cancelado', 'rechazada', 'rechazado')
                               ),

                -- Solicitud pendiente más antigua (alerta de gestión tardía)
                'masPendiente', (
                    SELECT JSON_BUILD_OBJECT(
                        'materia',         a2.asignatura,
                        'diasSinGestion',  EXTRACT(DAY FROM (NOW() - s2.fechahoracreacion))::INT,
                        'motivo',          s2.motivo
                    )
                    FROM   reforzamiento.tbsolicitudesrefuerzos s2
                    JOIN   reforzamiento.tbestadossolicitudesrefuerzos es2
                             ON es2.idestadosolicitudrefuerzo = s2.idestadosolicitudrefuerzo
                    JOIN   academico.tbasignaturas a2 ON a2.idasignatura = s2.idasignatura
                    WHERE  s2.iddocente  = v_docente_id
                      AND  s2.idperiodo  = v_periodo_id
                      AND  LOWER(es2.nombreestado) IN ('pendiente', 'en revisión', 'revision', 'en revision')
                    ORDER  BY s2.fechahoracreacion ASC
                    LIMIT  1
                )
            )
            FROM   reforzamiento.tbsolicitudesrefuerzos s
            JOIN   reforzamiento.tbestadossolicitudesrefuerzos es
                     ON es.idestadosolicitudrefuerzo = s.idestadosolicitudrefuerzo
            WHERE  s.iddocente = v_docente_id
              AND  s.idperiodo = v_periodo_id
        ),

        -- ── Sesiones hoy ────────────────────────────────────────────────────────
        'sesionesHoy', (
            SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)::INT
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            WHERE  rp.fechaprogramadarefuerzo = CURRENT_DATE
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Sesiones próximas 7 días ────────────────────────────────────────────
        'sesionesProximas7Dias', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'fecha',           rp.fechaprogramadarefuerzo,
                        'horaInicio',      fh.horainicio,
                        'modalidad',       m.modalidad,
                        'estado',          erp.estadorefuerzoprogramado,
                        'cantEstudiantes', (
                            SELECT COUNT(DISTINCT p.idestudiante)
                            FROM   reforzamiento.tbdetallesrefuerzosprogramadas d2
                            JOIN   reforzamiento.tbparticipantes p
                                     ON p.idsolicitudrefuerzo = d2.idsolicitudrefuerzo
                            WHERE  d2.idrefuerzoprogramado = rp.idrefuerzoprogramado
                              AND  d2.estado = true
                        ),
                        'materias', (
                            SELECT COALESCE(
                                JSON_AGG(DISTINCT a.asignatura),
                                '[]'::JSON
                            )
                            FROM   reforzamiento.tbdetallesrefuerzosprogramadas d3
                            JOIN   reforzamiento.tbsolicitudesrefuerzos sr3
                                     ON sr3.idsolicitudrefuerzo = d3.idsolicitudrefuerzo
                            JOIN   academico.tbasignaturas a ON a.idasignatura = sr3.idasignatura
                            WHERE  d3.idrefuerzoprogramado = rp.idrefuerzoprogramado
                              AND  d3.estado = true
                        )
                    )
                    ORDER BY rp.fechaprogramadarefuerzo, fh.horainicio
                ),
                '[]'::JSON
            )
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN   academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            JOIN   academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            WHERE  rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days'
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Sesiones pasadas sin resultado registrado ───────────────────────────
        'sesionesConRegistroPendiente', (
            SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)::INT
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            WHERE  rp.fechaprogramadarefuerzo < CURRENT_DATE
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  NOT EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbrefuerzosrealizados rr
                       WHERE  rr.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   )
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Métricas del período ────────────────────────────────────────────────
        'metricas', JSON_BUILD_OBJECT(

            -- Total de sesiones finalizadas/realizadas
            'totalSesionesRealizadas', (
                SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)
                FROM   reforzamiento.tbrefuerzosprogramados rp
                JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                         ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente  = v_docente_id
                  AND  sr.idperiodo  = v_periodo_id
                  AND  d.estado      = true
                  AND  LOWER(erp.estadorefuerzoprogramado) IN ('finalizado', 'finalizada', 'realizado', 'realizada')
            ),

            -- Tasa de asistencia promedio en las sesiones del docente (%)
            'tasaAsistencia', (
                SELECT CASE
                    WHEN COUNT(ar.idasistencia) = 0 THEN NULL
                    ELSE ROUND(
                        100.0 * COUNT(*) FILTER (WHERE ar.asistencia = true)
                             / NULLIF(COUNT(ar.idasistencia), 0),
                        1
                    )
                END
                FROM   reforzamiento.tbasistenciasrefuerzos ar
                JOIN   reforzamiento.tbrefuerzosprogramados rp
                         ON rp.idrefuerzoprogramado = ar.idrefuerzoprogramado
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
            ),

            -- Duración promedio de las sesiones realizadas (minutos)
            'promedioDuracionSesionMinutos', (
                SELECT ROUND(AVG(EXTRACT(EPOCH FROM rr.duracion) / 60), 0)::INT
                FROM   reforzamiento.tbrefuerzosrealizados rr
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rr.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
            ),

            -- Sesiones incompletas/interrumpidas (estado = 'I')
            'sesionesInterrumpidas', (
                SELECT COUNT(DISTINCT rr.idrefuerzorealizado)
                FROM   reforzamiento.tbrefuerzosrealizados rr
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rr.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
                  AND  rr.estado    = 'I'
            ),

            -- Materia con más solicitudes asignadas al docente este período
            'materiaMasDemandada', (
                SELECT JSON_BUILD_OBJECT(
                    'materia',          a.asignatura,
                    'totalSolicitudes', COUNT(*)
                )
                FROM   reforzamiento.tbsolicitudesrefuerzos s
                JOIN   academico.tbasignaturas a ON a.idasignatura = s.idasignatura
                WHERE  s.iddocente = v_docente_id
                  AND  s.idperiodo = v_periodo_id
                GROUP  BY a.asignatura
                ORDER  BY COUNT(*) DESC
                LIMIT  1
            )
        ),

        -- ── Estudiantes recurrentes (2+ solicitudes al mismo docente) ───────────
        'estudiantesRecurrentes', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'estudiante',      u.nombres || ' ' || u.apellidos,
                        'materia',         a.asignatura,
                        'totalSolicitudes', rec.cnt
                    )
                    ORDER BY rec.cnt DESC
                ),
                '[]'::JSON
            )
            FROM (
                SELECT sr.idestudiante,
                       sr.idasignatura,
                       COUNT(*) AS cnt
                FROM   reforzamiento.tbsolicitudesrefuerzos sr
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                GROUP  BY sr.idestudiante, sr.idasignatura
                HAVING COUNT(*) >= 2
            ) rec
            JOIN academico.tbestudiantes est ON est.idestudiante = rec.idestudiante
            JOIN general.tbusuarios u         ON u.idusuario      = est.idusuario
            JOIN academico.tbasignaturas a    ON a.idasignatura   = rec.idasignatura
        ),

        -- ── Historial reciente (últimas 5 sesiones con resultado registrado) ────
        'historialReciente', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'fecha',       rp.fechaprogramadarefuerzo,
                        'materia',     a.asignatura,
                        'observacion', rr.observacion,
                        'duracion',    rr.duracion,
                        'estadoSesion', CASE rr.estado
                                            WHEN 'F' THEN 'Finalizada'
                                            WHEN 'E' THEN 'En proceso'
                                            WHEN 'I' THEN 'Interrumpida'
                                            ELSE rr.estado
                                        END
                    )
                    ORDER BY rp.fechaprogramadarefuerzo DESC
                ),
                '[]'::JSON
            )
            FROM (
                -- Las 5 sesiones realizadas más recientes del docente
                SELECT DISTINCT rp2.idrefuerzoprogramado, rp2.fechaprogramadarefuerzo
                FROM   reforzamiento.tbrefuerzosprogramados rp2
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d2
                         ON d2.idrefuerzoprogramado = rp2.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr2
                         ON sr2.idsolicitudrefuerzo = d2.idsolicitudrefuerzo
                WHERE  sr2.iddocente = v_docente_id
                  AND  sr2.idperiodo = v_periodo_id
                  AND  d2.estado     = true
                  AND  EXISTS (
                           SELECT 1
                           FROM reforzamiento.tbrefuerzosrealizados rr2
                           WHERE rr2.idrefuerzoprogramado = rp2.idrefuerzoprogramado
                       )
                ORDER  BY rp2.fechaprogramadarefuerzo DESC
                LIMIT  5
            ) recientes
            JOIN reforzamiento.tbrefuerzosprogramados rp
                   ON rp.idrefuerzoprogramado = recientes.idrefuerzoprogramado
            JOIN reforzamiento.tbrefuerzosrealizados rr
                   ON rr.idrefuerzoprogramado = rp.idrefuerzoprogramado
            -- Toma la materia de la primera solicitud de cada sesión
            JOIN LATERAL (
                SELECT DISTINCT ON (d3.idrefuerzoprogramado) a3.asignatura
                FROM   reforzamiento.tbdetallesrefuerzosprogramadas d3
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr3
                         ON sr3.idsolicitudrefuerzo = d3.idsolicitudrefuerzo
                JOIN   academico.tbasignaturas a3 ON a3.idasignatura = sr3.idasignatura
                WHERE  d3.idrefuerzoprogramado = rp.idrefuerzoprogramado
                  AND  d3.estado = true
                LIMIT  1
            ) materia_lateral(asignatura) ON true
            JOIN academico.tbasignaturas a ON a.asignatura = materia_lateral.asignatura
        )

    ); -- fin JSON_BUILD_OBJECT principal
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_docente_chat_context(p_user_id integer) OWNER TO sgra_backup;

--
-- Name: fn_get_estudiante_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    v_period_id := academico.fn_sl_id_periodo_activo();
    IF v_period_id IS NULL THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'periodo', (
            SELECT p.periodo FROM academico.tbperiodos p WHERE p.idperiodo = v_period_id
        ),

        'resumen', (
            SELECT json_build_object(
                'total',        COUNT(*),
                'pendientes',   COUNT(*) FILTER (WHERE esr.nombreestado = 'Pendiente'),
                'enRevision',   COUNT(*) FILTER (WHERE esr.nombreestado = 'En revisión'),
                'aceptadas',    COUNT(*) FILTER (WHERE esr.nombreestado = 'Aceptada'),
                'finalizadas',  COUNT(*) FILTER (WHERE esr.nombreestado = 'Finalizada'),
                'canceladas',   COUNT(*) FILTER (WHERE esr.nombreestado = 'Cancelada')
            )
            FROM reforzamiento.tbsolicitudesrefuerzos sr
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            WHERE sr.idestudiante = v_student_id
              AND sr.idperiodo = v_period_id
        ),

        'solicitudesActivas', (
            SELECT COALESCE(json_agg(json_build_object(
                'id',           sr.idsolicitudrefuerzo,
                'asignatura',   a.asignatura,
                'motivo',       sr.motivo,
                'estado',       esr.nombreestado,
                'tipo',         ts.tiposesion,
                'docente',      CONCAT(u.nombres, ' ', u.apellidos),
                'fechaCreacion',TO_CHAR(sr.fechahoracreacion, 'DD/MM/YYYY HH24:MI'),
                'diasEspera',   EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER
            ) ORDER BY sr.fechahoracreacion DESC), '[]'::json)
            FROM reforzamiento.tbsolicitudesrefuerzos sr
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
            JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
            JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
            JOIN general.tbusuarios u ON u.idusuario = d.idusuario
            WHERE sr.idestudiante = v_student_id
              AND sr.idperiodo = v_period_id
              AND esr.nombreestado NOT IN ('Finalizada', 'Cancelada', 'Rechazada')
        ),

        'sesionesProximas', (
            SELECT COALESCE(json_agg(json_build_object(
                'idSesion',     rp.idrefuerzoprogramado,
                'fecha',        TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
                'horaInicio',   TO_CHAR(fh.horainicio, 'HH24:MI'),
                'horaFin',      TO_CHAR(fh.horariofin, 'HH24:MI'),
                'modalidad',    m.modalidad,
                'asignatura',   a.asignatura,
                'docente',      CONCAT(u.nombres, ' ', u.apellidos),
                'estado',       erp.estadorefuerzoprogramado
            ) ORDER BY rp.fechaprogramadarefuerzo ASC), '[]'::json)
            FROM reforzamiento.tbrefuerzosprogramados rp
            JOIN reforzamiento.tbestadosrefuerzosprogramados erp
                ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
                ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado AND drp.estado = true
            JOIN reforzamiento.tbsolicitudesrefuerzos sr
                ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
            JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
            JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
            JOIN general.tbusuarios u ON u.idusuario = d.idusuario
            WHERE sr.idestudiante = v_student_id
              AND rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days'
        ),

        'historialReciente', (
            SELECT COALESCE(json_agg(json_build_object(
                'id',           sub.idsolicitudrefuerzo,
                'asignatura',   a.asignatura,
                'motivo',       sub.motivo,
                'estado',       esr.nombreestado,
                'tipo',         ts.tiposesion,
                'fechaCreacion',TO_CHAR(sub.fechahoracreacion, 'DD/MM/YYYY')
            ) ORDER BY sub.fechahoracreacion DESC), '[]'::json)
            FROM (
                SELECT sr.* FROM reforzamiento.tbsolicitudesrefuerzos sr
                JOIN reforzamiento.tbestadossolicitudesrefuerzos e2
                    ON e2.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
                WHERE sr.idestudiante = v_student_id
                  AND e2.nombreestado IN ('Finalizada', 'Cancelada', 'Rechazada')
                ORDER BY sr.fechahoracreacion DESC
                LIMIT 3
            ) sub
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sub.idestadosolicitudrefuerzo
            JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sub.idtiposesion
            JOIN academico.tbasignaturas a ON a.idasignatura = sub.idasignatura
        )

    ) INTO v_result;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ff6wIVjqaPZ0cEBZpgljWh0AfFdCEJtiZc91WnKQmDajlMeP5oIuukeFJWm3eKC

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict leuyTer6mBXfxVzZcIx8YYOTqp3CRdotdX8qibOEZfQHrnbb3Zn0L7H2gzXL99w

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
-- Name: fn_get_estudiante_request_context(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    -- Validar que la solicitud pertenece a este estudiante
    IF NOT EXISTS (
        SELECT 1 FROM reforzamiento.tbsolicitudesrefuerzos sr
        WHERE sr.idsolicitudrefuerzo = p_request_id
          AND sr.idestudiante = v_student_id
    ) THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'solicitud', json_build_object(
            'id',           sr.idsolicitudrefuerzo,
            'motivo',       sr.motivo,
            'fechaCreacion',TO_CHAR(sr.fechahoracreacion, 'DD/MM/YYYY HH24:MI'),
            'diasEspera',   EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER,
            'estado',       esr.nombreestado,
            'tipo',         ts.tiposesion
        ),

        'asignatura', json_build_object(
            'codigo',  sr.idasignatura::TEXT,
            'nombre',  a.asignatura
        ),

        'docente',  CONCAT(u.nombres, ' ', u.apellidos),

        'periodo',  p.periodo,

        'sesionProgramada', (
            SELECT json_build_object(
                'idSesion',         rp.idrefuerzoprogramado,
                'fecha',            TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
                'horaInicio',       TO_CHAR(fh.horainicio, 'HH24:MI'),
                'horaFin',          TO_CHAR(fh.horariofin, 'HH24:MI'),
                'modalidad',        m.modalidad,
                'estadoSesion',     erp.estadorefuerzoprogramado
            )
            FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
            JOIN reforzamiento.tbrefuerzosprogramados rp
                ON rp.idrefuerzoprogramado = drp.idrefuerzoprogramado
            JOIN reforzamiento.tbestadosrefuerzosprogramados erp
                ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            WHERE drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
              AND drp.estado = true
            ORDER BY rp.fechaprogramadarefuerzo DESC
            LIMIT 1
        ),

        'observacionDocente', (
            SELECT rr.observacion
            FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
            JOIN reforzamiento.tbrefuerzosrealizados rr
                ON rr.idrefuerzoprogramado = drp.idrefuerzoprogramado
            WHERE drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
              AND rr.estado = 'F'
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        )

    ) INTO v_result
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
    JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
    JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    JOIN academico.tbperiodos p ON p.idperiodo = sr.idperiodo
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND sr.idestudiante = v_student_id;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict leuyTer6mBXfxVzZcIx8YYOTqp3CRdotdX8qibOEZfQHrnbb3Zn0L7H2gzXL99w

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict G4Ezqowoil02iiTBzralVwZRgqy6rSx6egHDIiwqqtcSMpqII1reKlg2p9efDNl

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
-- Name: fn_get_estudiante_session_context(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    -- Validar que el estudiante es solicitante principal o participante de esta sesión
    IF NOT EXISTS (
        SELECT 1 FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
        JOIN reforzamiento.tbsolicitudesrefuerzos sr
            ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
        WHERE drp.idrefuerzoprogramado = p_session_id
          AND drp.estado = true
          AND (
              sr.idestudiante = v_student_id
              OR EXISTS (
                  SELECT 1 FROM reforzamiento.tbparticipantes p2
                  WHERE p2.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
                    AND p2.idestudiante = v_student_id
              )
          )
    ) THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'sesion', json_build_object(
            'id',               rp.idrefuerzoprogramado,
            'fecha',            TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
            'horaInicio',       TO_CHAR(fh.horainicio, 'HH24:MI'),
            'horaFin',          TO_CHAR(fh.horariofin, 'HH24:MI'),
            'duracionEstimada', TO_CHAR(rp.duracionestimado, 'HH24:MI'),
            'modalidad',        m.modalidad,
            'estado',           erp.estadorefuerzoprogramado
        ),

        'asignatura',       a.asignatura,
        'docente',          CONCAT(u.nombres, ' ', u.apellidos),
        'motivoOriginal',   sr.motivo,
        'tipoSesion',       ts.tiposesion,

        -- Null si la sesión aún no se realizó (usado en session-prep)
        -- Populated si ya finalizó (usado en post-session)
        'observacionDocente', (
            SELECT rr.observacion
            FROM reforzamiento.tbrefuerzosrealizados rr
            WHERE rr.idrefuerzoprogramado = p_session_id
              AND rr.estado = 'F'
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        ),

        -- F=Finalizado, E=En proceso, I=Interrumpido, null=sin registro aún
        'estadoRefuerzo', (
            SELECT rr.estado::TEXT
            FROM reforzamiento.tbrefuerzosrealizados rr
            WHERE rr.idrefuerzoprogramado = p_session_id
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        ),

        -- Asistencia del propio estudiante a esta sesión
        'asistenciaEstudiante', (
            SELECT ar.asistencia
            FROM reforzamiento.tbasistenciasrefuerzos ar
            JOIN reforzamiento.tbparticipantes p3
                ON p3.idparticipante = ar.idparticipante
            WHERE ar.idrefuerzoprogramado = p_session_id
              AND p3.idestudiante = v_student_id
            LIMIT 1
        )

    ) INTO v_result
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados erp
        ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
    JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
        ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado AND drp.estado = true
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
    JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
    JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
    JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE rp.idrefuerzoprogramado = p_session_id
      AND (
          sr.idestudiante = v_student_id
          OR EXISTS (
              SELECT 1 FROM reforzamiento.tbparticipantes p4
              WHERE p4.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
                AND p4.idestudiante = v_student_id
          )
      )
    LIMIT 1;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict G4Ezqowoil02iiTBzralVwZRgqy6rSx6egHDIiwqqtcSMpqII1reKlg2p9efDNl

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict M72Qcgm9773dh13CA6CHKNXfo3I5BKHfl9mmjw1e4aajWTvJ2l0R1UaNpcQ2jiz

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
-- Name: fn_get_ids_sesiones_proximas(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_ids_sesiones_proximas() RETURNS SETOF integer
    LANGUAGE sql STABLE
    AS $$                                                                                                                                                                                               
      SELECT DISTINCT sr.idrefuerzoprogramado
      FROM reforzamiento.tbrefuerzosprogramados sr
      INNER JOIN reforzamiento.tbdetallesrefuerzosprogramadas srd
          ON srd.idrefuerzoprogramado = sr.idrefuerzoprogramado
      WHERE sr.fechaprogramadarefuerzo >= CURRENT_DATE
        AND srd.estado = true;
  $$;


ALTER FUNCTION reforzamiento.fn_get_ids_sesiones_proximas() OWNER TO sgra_backup;

--
-- Name: fn_get_request_status_id(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_request_status_id(p_status_name text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
BEGIN
    SELECT idestadosolicitudrefuerzo
    INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos
    WHERE LOWER(nombreestado) = LOWER(p_status_name)
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'Estado de solicitud % no encontrado', p_status_name;
    END IF;

    RETURN v_status_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_request_status_id(p_status_name text) OWNER TO sgra_backup;

--
-- Name: fn_get_scheduled_status_id(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_scheduled_status_id(p_status_name text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
BEGIN
    SELECT idestadorefuerzoprogramado
    INTO v_status_id
    FROM reforzamiento.tbestadosrefuerzosprogramados
    WHERE LOWER(estadorefuerzoprogramado) = LOWER(p_status_name)
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'Estado de refuerzo programado % no encontrado', p_status_name;
    END IF;

    RETURN v_status_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_scheduled_status_id(p_status_name text) OWNER TO sgra_backup;

--
-- Name: fn_get_teacher_id(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_teacher_id(p_user_id integer) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RAISE EXCEPTION 'No se encontro docente activo para el usuario %', p_user_id;
    END IF;

    RETURN v_teacher_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_teacher_id(p_user_id integer) OWNER TO sgra_backup;

--
-- Name: fn_in_nueva_solicitud_estudiante_v2(integer, integer, integer, integer, character varying, integer, smallint, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint DEFAULT NULL::smallint, p_preferred_slot integer DEFAULT NULL::integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id     INTEGER;
    v_request_id     INTEGER;
    v_status_id      INTEGER;
    v_existing       INTEGER;
    v_participant_id INTEGER;
BEGIN
    -- Obtener estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RAISE EXCEPTION 'Estudiante no encontrado para el usuario %', p_user_id;
    END IF;

    -- Validar que no exista otra solicitud activa para la misma asignatura
    SELECT sr.idsolicitudrefuerzo INTO v_existing
    FROM reforzamiento.tbsolicitudesrefuerzos sr
             INNER JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idestudiante = v_student_id
      AND sr.idasignatura = p_subject_id
      AND sr.idperiodo = p_period_id
      AND esr.nombreestado NOT IN ('Cancelada', 'Rechazada', 'Completada')
    LIMIT 1;

    IF v_existing IS NOT NULL THEN
        RAISE EXCEPTION 'Ya existe una solicitud en proceso para esta asignatura. Solo puedes crear una nueva cuando la anterior este cancelada o finalizada.';
    END IF;

    -- Obtener estado inicial "Pendiente"
    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.estado = true
    ORDER BY esr.idestadosolicitudrefuerzo
    LIMIT 1;

    -- Insertar solicitud con franja preferida opcional
    INSERT INTO reforzamiento.tbsolicitudesrefuerzos (
        idestudiante,
        idasignatura,
        iddocente,
        idtiposesion,
        idestadosolicitudrefuerzo,
        idperiodo,
        motivo,
        fechahoracreacion,
        diasemana_preferida,
        idfranjahoraria_preferida
    ) VALUES (
        v_student_id,
        p_subject_id,
        p_teacher_id,
        p_session_type_id,
        v_status_id,
        p_period_id,
        p_reason,
        NOW(),
        p_preferred_day,
        p_preferred_slot
    )
    RETURNING idsolicitudrefuerzo INTO v_request_id;

    -- Registrar al creador como participante y aceptarlo automaticamente
    v_participant_id := reforzamiento.fn_in_participante_solicitud(v_request_id, v_student_id);

    UPDATE reforzamiento.tbparticipantes
    SET participacion = true
    WHERE idparticipante = v_participant_id;

    RETURN v_request_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict M72Qcgm9773dh13CA6CHKNXfo3I5BKHfl9mmjw1e4aajWTvJ2l0R1UaNpcQ2jiz

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FHNdeTh8w8q6maveumXM2lhMpWFYYUV241TS9tyLFWSAmZRMMyiRwuf8sXdDsAp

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
-- Name: fn_in_participante_solicitud(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_id INTEGER;
BEGIN
    INSERT INTO reforzamiento.tbparticipantes (
        idsolicitudrefuerzo,
        idestudiante,
        participacion
    ) VALUES (
        p_request_id,
        p_student_id,
        false  -- invitado, pendiente de aceptar
    )
    RETURNING idparticipante INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FHNdeTh8w8q6maveumXM2lhMpWFYYUV241TS9tyLFWSAmZRMMyiRwuf8sXdDsAp

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict RbuHIMXKKhnPN13iz1ab2VyBmnKUlMKRPU81yG3tsBz6M5umIzlRz3bhpBSkeP2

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
-- Name: fn_in_recurso_solicitud(integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_in_recurso_solicitud(p_request_id integer, p_file_url text) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_id INTEGER;
BEGIN
    INSERT INTO reforzamiento.tbrecursossolicitudesrefuerzos (
        idsolicitudrefuerzo,
        urlarchivosolicitudrefuerzo
    ) VALUES (
        p_request_id,
        p_file_url
    )
    RETURNING idrecursosolicitudrefuerzo INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_in_recurso_solicitud(p_request_id integer, p_file_url text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict RbuHIMXKKhnPN13iz1ab2VyBmnKUlMKRPU81yG3tsBz6M5umIzlRz3bhpBSkeP2

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gtipzTZBLolKiSICkmDej1r3B7DHDYqhpx74hrE7tBdoaTmfXOnXbAlutsZ6F2Y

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
-- Name: fn_sl_asignaturas_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) RETURNS TABLE(idasignatura integer, asignatura text, semestre smallint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
BEGIN
    -- Obtener el ID del estudiante a partir del usuario
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN;
    END IF;

    -- Obtener el periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

    IF v_period_id IS NULL THEN
        RETURN;
    END IF;

    -- Listar asignaturas matriculadas en el periodo activo
    RETURN QUERY
    SELECT DISTINCT
        a.idasignatura,
        a.asignatura,
        a.semestre
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    JOIN academico.tbasignaturas a ON a.idasignatura = dm.idasignatura
    WHERE m.idestudiante = v_student_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
      AND a.estado = true
    ORDER BY a.semestre, a.asignatura;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gtipzTZBLolKiSICkmDej1r3B7DHDYqhpx74hrE7tBdoaTmfXOnXbAlutsZ6F2Y

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gSTbi9qwjpo3eUpW6EvoEaw8VaqVPkACMLENf9IFMareanWNIi2kpAqwN5C1Qe2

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
-- Name: fn_sl_cat_tipos_sesion(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() RETURNS TABLE(idtiposesion integer, tiposesion character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT ts.idtiposesion, ts.tiposesion::VARCHAR
    FROM reforzamiento.tbtipossesiones ts
    WHERE ts.estado = true
    ORDER BY ts.idtiposesion;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gSTbi9qwjpo3eUpW6EvoEaw8VaqVPkACMLENf9IFMareanWNIi2kpAqwN5C1Qe2

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vHaH8xXosQJ79pPfwO0ZS4ccUQAkSczNoswik606A16tibMXyc9rsY3UDYn4gkG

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
-- Name: fn_sl_companeros_por_asignatura(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) RETURNS TABLE(student_id integer, full_name text, email character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_period_id INTEGER;
	v_paralelo_id INTEGER;
BEGIN
    -- Obtener periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

	-- Obtener el paralelo del estudiante
	SELECT dm.idparalelo INTO v_paralelo_id
	FROM academico.tbmatriculas m
	JOIN academico.tbdetallematricula dm ON m.idmatricula = dm.idmatricula
	JOIN academico.tbestudiantes e ON e.idestudiante = m.idestudiante
	JOIN general.tbusuarios g ON g.idusuario = e.idusuario
	WHERE dm.idasignatura = p_subject_id
	AND g.idusuario = p_current_user_id
	AND m.idperiodo = v_period_id;

    IF v_period_id IS NULL THEN RETURN; END IF;
	IF v_paralelo_id IS NULL THEN RETURN; END IF;
	
    RETURN QUERY
    SELECT DISTINCT
        e.idestudiante AS student_id,
        CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS full_name,
        u.correo::VARCHAR AS email
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    JOIN academico.tbestudiantes e ON e.idestudiante = m.idestudiante
    JOIN general.tbusuarios u ON u.idusuario = e.idusuario
    WHERE dm.idasignatura = p_subject_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
      AND e.estado = true
	  AND dm.idparalelo = v_paralelo_id
      AND e.idusuario != p_current_user_id
    ORDER BY full_name;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vHaH8xXosQJ79pPfwO0ZS4ccUQAkSczNoswik606A16tibMXyc9rsY3UDYn4gkG

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8bmcAQQX0cL7NUG4t2SjPKVycxcXEMXWObqYa8XXU8VeEcpxNzCI8ppaHgL5muV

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
-- Name: fn_sl_dashboard_estudiante_ui(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer) RETURNS TABLE(pendientes bigint, aceptadas bigint, proximas bigint, realizadas bigint, canceladas bigint, invitaciones_grupales bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN QUERY SELECT 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT;
        RETURN;
    END IF;

    -- Resolver periodo
    IF p_period_id IS NOT NULL THEN
        v_period_id := p_period_id;
    ELSE
        SELECT p.idperiodo INTO v_period_id
        FROM academico.tbperiodos p
        WHERE p.estado = true
          AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
        LIMIT 1;
    END IF;

    RETURN QUERY
    SELECT
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Pendiente'  THEN 1 ELSE 0 END), 0)::BIGINT AS pendientes,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Aceptada'   THEN 1 ELSE 0 END), 0)::BIGINT AS aceptadas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Programada' THEN 1 ELSE 0 END), 0)::BIGINT AS proximas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Completada'  THEN 1 ELSE 0 END), 0)::BIGINT AS realizadas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Cancelada'  THEN 1 ELSE 0 END), 0)::BIGINT AS canceladas,
        -- Invitaciones grupales pendientes de respuesta
        (
            SELECT COUNT(*)
            FROM reforzamiento.tbparticipantes p
            JOIN reforzamiento.tbsolicitudesrefuerzos sr2
                ON sr2.idsolicitudrefuerzo = p.idsolicitudrefuerzo
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr2
                ON esr2.idestadosolicitudrefuerzo = sr2.idestadosolicitudrefuerzo
            WHERE p.idestudiante = v_student_id
              AND sr2.idestudiante <> v_student_id
              AND p.participacion IS FALSE
              AND esr2.nombreestado = 'Pendiente'
              AND (v_period_id IS NULL OR sr2.idperiodo = v_period_id)
        )::BIGINT AS invitaciones_grupales
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idestudiante = v_student_id
      AND sr.idperiodo = v_period_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8bmcAQQX0cL7NUG4t2SjPKVycxcXEMXWObqYa8XXU8VeEcpxNzCI8ppaHgL5muV

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict tOxpzDO1RWQsL8czQrsCNqVdesbkRpiUTsYBtpo7cV35Qs7mH2rZ9PIH9rA78WM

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
-- Name: fn_sl_detalle_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS TABLE(request_id integer, request_datetime timestamp without time zone, subject_name text, subject_code text, teacher_name text, session_type text, status_name text, scheduled_date text, start_time text, end_time text, estimated_duration text, modality text, work_area_type text, teacher_observation text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        sr.idsolicitudrefuerzo,
        sr.fechahoracreacion,
        a.asignatura::TEXT,
        a.idasignatura::TEXT,
        (u.nombres || ' ' || u.apellidos)::TEXT,
        tts.tiposesion::TEXT,
        est.nombreestado::TEXT,
        -- Sesión programada por el docente (NULL si aún no acepta)
        TO_CHAR(rfp.fechaprogramadarefuerzo, 'YYYY-MM-DD')::TEXT,
        TO_CHAR(fh.horainicio,  'HH24:MI')::TEXT,
        TO_CHAR(fh.horariofin,  'HH24:MI')::TEXT,
        rfp.duracionestimado::TEXT,
        modi.modalidad::TEXT,
        wat.tipoareatrabajo::TEXT,
        rfp.motivo::TEXT
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN  academico.tbasignaturas                       a    ON a.idasignatura                  = sr.idasignatura
    JOIN  general.tbusuarios                            u    ON u.idusuario                     = sr.iddocente
    JOIN  reforzamiento.tbtipossesiones                 tts  ON tts.idtiposesion               = sr.idtiposesion
    JOIN  reforzamiento.tbestadossolicitudesrefuerzos   est  ON est.idestadosolicitudrefuerzo  = sr.idestadosolicitudrefuerzo
	JOIN  academico.tbestudiantes                       e    ON e.idusuario = u.idusuario
    -- LEFT JOIN: solicitudes pendientes (sin sesión) también deben aparecer
    LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas dsp ON dsp.idsolicitudrefuerzo      = sr.idsolicitudrefuerzo
    LEFT JOIN reforzamiento.tbrefuerzosprogramados          rfp ON rfp.idrefuerzoprogramado    = dsp.idrefuerzoprogramado
    LEFT JOIN academico.tbfranjashorarias                   fh  ON fh.idfranjahoraria          = rfp.idfranjahoraria
    LEFT JOIN academico.tbmodalidades                       modi ON modi.idmodalidad            = rfp.idmodalidad
    LEFT JOIN reforzamiento.tbrefuerzospresenciales         rp  ON rp.idrefuerzoprogramado     = dsp.idrefuerzoprogramado
    LEFT JOIN reforzamiento.tbtiposareastrabajos            wat ON wat.idtipoareatrabajo        = rp.idtipoareatrabajo
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND e.idusuario        = p_user_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict tOxpzDO1RWQsL8czQrsCNqVdesbkRpiUTsYBtpo7cV35Qs7mH2rZ9PIH9rA78WM

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 4lDmB1hcsM0PG5wZIbxrELMyYkxJu48u6UeMzO4PKtSrTIHe4w5qLXYpN6FaHCn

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
-- Name: fn_sl_docente_por_asignatura_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) RETURNS TABLE(iddocente integer, nombre_completo text, correo character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id  INTEGER;
    v_period_id   INTEGER;
    v_parallel_id INTEGER;
BEGIN
    -- Obtener estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    -- Obtener periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

    IF v_period_id IS NULL THEN RETURN; END IF;

    -- Obtener el paralelo del estudiante para esta asignatura
    SELECT dm.idparalelo INTO v_parallel_id
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    WHERE m.idestudiante = v_student_id
      AND dm.idasignatura = p_subject_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
    LIMIT 1;

    IF v_parallel_id IS NULL THEN RETURN; END IF;

    -- Buscar el docente asignado a ese paralelo + asignatura + periodo
    RETURN QUERY
    SELECT
        d.iddocente,
        CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS nombre_completo,
        u.correo::VARCHAR
    FROM academico.tbclases c
    JOIN academico.tbdocentes d ON d.iddocente = c.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE c.idasignatura = p_subject_id
      AND c.idparalelo = v_parallel_id
      AND c.idperiodo = v_period_id
      AND c.estado = true
      AND d.estado = true
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 4lDmB1hcsM0PG5wZIbxrELMyYkxJu48u6UeMzO4PKtSrTIHe4w5qLXYpN6FaHCn

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 7vBAzdngdxfKWnfL2XoCGiHm6dcEodoeJVP3RshecAgbspY0nZswXA41vcpya59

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
-- Name: fn_sl_historial_invitaciones_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) RETURNS TABLE(idparticipante integer, idsolicitudrefuerzo integer, asignatura text, semestre smallint, solicitante text, correo_solicitante character varying, docente text, tipo_sesion character varying, motivo character varying, fecha_solicitud timestamp without time zone, estado_invitacion text, estado_solicitud text, total_invitados bigint, total_aceptados bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    RETURN QUERY
    SELECT
        p.idparticipante,
        sr.idsolicitudrefuerzo,
        a.asignatura,
        a.semestre,
        CONCAT(u_sol.nombres, ' ', u_sol.apellidos)::TEXT       AS solicitante,
        u_sol.correo::VARCHAR                                    AS correo_solicitante,
        CONCAT(u_doc.nombres, ' ', u_doc.apellidos)::TEXT       AS docente,
        ts.tiposesion::VARCHAR                                   AS tipo_sesion,
        sr.motivo::VARCHAR,
        sr.fechahoracreacion                                     AS fecha_solicitud,
        CASE
            WHEN p.participacion = true THEN 'Aceptada'
            ELSE 'Rechazada'
        END::TEXT                                                 AS estado_invitacion,
        esr.nombreestado::TEXT                                    AS estado_solicitud,  -- ← NUEVO
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)  AS total_invitados,
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
           AND px.participacion = true)                          AS total_aceptados
    FROM reforzamiento.tbparticipantes p
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = p.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a
        ON a.idasignatura = sr.idasignatura
    JOIN academico.tbestudiantes e_sol
        ON e_sol.idestudiante = sr.idestudiante
    JOIN general.tbusuarios u_sol
        ON u_sol.idusuario = e_sol.idusuario
    JOIN academico.tbdocentes d
        ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u_doc
        ON u_doc.idusuario = d.idusuario
    JOIN reforzamiento.tbtipossesiones ts
        ON ts.idtiposesion = sr.idtiposesion
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr          -- ← NUEVO JOIN
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE p.idestudiante = v_student_id
      AND sr.idestudiante <> v_student_id
      AND p.participacion IS NOT NULL
      AND NOT (p.participacion = false AND EXISTS (
          SELECT 1 FROM reforzamiento.tbestadossolicitudesrefuerzos esr2
          WHERE esr2.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            AND esr2.nombreestado = 'Pendiente'
      ) AND p.participacion = false)
    ORDER BY sr.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7vBAzdngdxfKWnfL2XoCGiHm6dcEodoeJVP3RshecAgbspY0nZswXA41vcpya59

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gz7FfsRGz67QZqpe5YeUTj6Ykuhf1i7cFyjvorI3E5P72a76CxfG3xKfeUvehH2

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
-- Name: fn_sl_historial_solicitudes_estudiante_ui(integer, integer, integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer, p_page integer DEFAULT 1, p_size integer DEFAULT 10, p_status_id integer DEFAULT NULL::integer) RETURNS TABLE(idsolicitudrefuerzo integer, fechahoracreacion timestamp without time zone, asignatura text, temario text, unidad smallint, docente text, tipo text, estado_id integer, estado text, motivo text, diasolicitado smallint, total_count bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
    v_offset     INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    IF p_period_id IS NOT NULL THEN
        v_period_id := p_period_id;
    ELSE
        -- Si no se indica periodo, mostrar todos
        v_period_id := NULL;
    END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT
            sr.idsolicitudrefuerzo,
            sr.fechahoracreacion,
            a.asignatura::TEXT                                  AS asignatura,
            sr.motivo::TEXT                                     AS temario,
            a.semestre                                          AS unidad,
            CONCAT(u.nombres, ' ', u.apellidos)::TEXT          AS docente,
            ts.tiposesion::TEXT                                 AS tipo,
            esr.idestadosolicitudrefuerzo                       AS estado_id,
            esr.nombreestado::TEXT                              AS estado,
            sr.motivo::TEXT                                     AS motivo,
            0::SMALLINT                                        AS diasolicitado
        FROM reforzamiento.tbsolicitudesrefuerzos sr
        JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
            ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
        JOIN reforzamiento.tbtipossesiones ts
            ON ts.idtiposesion = sr.idtiposesion
        JOIN academico.tbasignaturas a
            ON a.idasignatura = sr.idasignatura
        JOIN academico.tbdocentes d
            ON d.iddocente = sr.iddocente
        JOIN general.tbusuarios u
            ON u.idusuario = d.idusuario
        WHERE sr.idestudiante = v_student_id
          AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
          AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
    )
    SELECT
        f.idsolicitudrefuerzo,
        f.fechahoracreacion,
        f.asignatura,
        f.temario,
        f.unidad,
        f.docente,
        f.tipo,
        f.estado_id,
        f.estado,
        f.motivo,
        f.diasolicitado,
        COUNT(*) OVER()::BIGINT AS total_count
    FROM filtered f
    ORDER BY f.fechahoracreacion DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer, p_page integer, p_size integer, p_status_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gz7FfsRGz67QZqpe5YeUTj6Ykuhf1i7cFyjvorI3E5P72a76CxfG3xKfeUvehH2

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Sddrdk6ftMDFwX3hFQWT23Rdfw9ApxAc3WQpXX0BsMP3kbo2kfrGiXKuMjbamA5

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
-- Name: fn_sl_invitaciones_grupales_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) RETURNS TABLE(idparticipante integer, idsolicitudrefuerzo integer, asignatura text, semestre smallint, solicitante text, correo_solicitante character varying, docente text, tipo_sesion character varying, motivo character varying, fecha_solicitud timestamp without time zone, total_invitados bigint, total_aceptados bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
BEGIN
    -- Obtener el ID del estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    RETURN QUERY
    SELECT
        p.idparticipante,
        sr.idsolicitudrefuerzo,
        a.asignatura,
        a.semestre,
        CONCAT(u_sol.nombres, ' ', u_sol.apellidos)::TEXT       AS solicitante,
        u_sol.correo::VARCHAR                                    AS correo_solicitante,
        CONCAT(u_doc.nombres, ' ', u_doc.apellidos)::TEXT       AS docente,
        ts.tiposesion::VARCHAR                                   AS tipo_sesion,
        sr.motivo::VARCHAR,
        sr.fechahoracreacion                                     AS fecha_solicitud,
        -- Conteo de invitados totales en esta solicitud
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)  AS total_invitados,
        -- Conteo de aceptados
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
           AND px.participacion = true)                          AS total_aceptados
    FROM reforzamiento.tbparticipantes p
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = p.idsolicitudrefuerzo
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    JOIN academico.tbasignaturas a
        ON a.idasignatura = sr.idasignatura
    JOIN academico.tbestudiantes e_sol
        ON e_sol.idestudiante = sr.idestudiante
    JOIN general.tbusuarios u_sol
        ON u_sol.idusuario = e_sol.idusuario
    JOIN academico.tbdocentes d
        ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u_doc
        ON u_doc.idusuario = d.idusuario
    JOIN reforzamiento.tbtipossesiones ts
        ON ts.idtiposesion = sr.idtiposesion
    WHERE p.idestudiante = v_student_id
      AND p.participacion = false          -- solo invitaciones pendientes
      AND esr.nombreestado = 'Pendiente'   -- solo si la solicitud aún está pendiente
    ORDER BY sr.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Sddrdk6ftMDFwX3hFQWT23Rdfw9ApxAc3WQpXX0BsMP3kbo2kfrGiXKuMjbamA5

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jph77lttAFC5Hem48WJyAsFk9Bw6bUjp61ROYYtonLQiUviTrfsqjVErfvxfBDO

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
-- Name: fn_sl_mis_solicitudes_chips(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_mis_solicitudes_chips(p_user_id integer, p_period_id integer DEFAULT NULL::integer) RETURNS TABLE(pendientes bigint, aceptadas bigint, programadas bigint, completadas bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER; v_period_id INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN QUERY SELECT 0::BIGINT,0::BIGINT,0::BIGINT,0::BIGINT; RETURN; END IF;

    IF p_period_id IS NOT NULL THEN v_period_id := p_period_id;
    ELSE SELECT p.idperiodo INTO v_period_id FROM academico.tbperiodos p
         WHERE p.estado = true AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin LIMIT 1;
    END IF;

    RETURN QUERY
    SELECT
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Pendiente'  THEN 1 ELSE 0 END),0)::BIGINT,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Aceptada'   THEN 1 ELSE 0 END),0)::BIGINT,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Programada' THEN 1 ELSE 0 END),0)::BIGINT,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Completada'  THEN 1 ELSE 0 END),0)::BIGINT
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idestudiante = v_student_id AND (v_period_id IS NULL OR sr.idperiodo = v_period_id);
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_mis_solicitudes_chips(p_user_id integer, p_period_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict jph77lttAFC5Hem48WJyAsFk9Bw6bUjp61ROYYtonLQiUviTrfsqjVErfvxfBDO

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HyVOQcApuJdEe5wkEB5oTuZ49mPjdp3VM3Ulg9gCtirIbUekPtGnNTJeIGAEIt3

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
-- Name: fn_sl_mis_solicitudes_resumen(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer DEFAULT NULL::integer) RETURNS TABLE(estado_id integer, estado text, total bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE v_student_id INTEGER; v_period_id INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;
    IF v_student_id IS NULL THEN RETURN; END IF;

    IF p_period_id IS NOT NULL THEN v_period_id := p_period_id;
    ELSE SELECT p.idperiodo INTO v_period_id FROM academico.tbperiodos p
         WHERE p.estado = true AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin LIMIT 1;
    END IF;

    RETURN QUERY
    SELECT esr.idestadosolicitudrefuerzo, esr.nombreestado::TEXT,
           COUNT(sr.idsolicitudrefuerzo)::BIGINT
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    LEFT JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo
       AND sr.idestudiante = v_student_id
       AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
    WHERE esr.estado = true
    GROUP BY esr.idestadosolicitudrefuerzo, esr.nombreestado
    ORDER BY esr.idestadosolicitudrefuerzo;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HyVOQcApuJdEe5wkEB5oTuZ49mPjdp3VM3Ulg9gCtirIbUekPtGnNTJeIGAEIt3

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict TjvUqbzkwqNV2eN5hlgrRdqQ0iPHB6bhb6TpbU8pam1eUdigCIuAjgLYKmSqvld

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
-- Name: fn_sl_mis_solicitudes_ui(integer, integer, integer, integer, integer, character varying, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer, p_status_id integer DEFAULT NULL::integer, p_session_type_id integer DEFAULT NULL::integer, p_subject_id integer DEFAULT NULL::integer, p_search character varying DEFAULT NULL::character varying, p_page integer DEFAULT 1, p_size integer DEFAULT 10) RETURNS TABLE(idsolicitudrefuerzo integer, fecha_hora timestamp without time zone, asignatura_codigo text, asignatura_nombre text, tema text, docente text, tipo text, estado text, total_count bigint, franja_dia text, franja_inicio time without time zone, franja_fin time without time zone)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
    v_offset     INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    IF p_period_id IS NOT NULL THEN
        v_period_id := p_period_id;
    ELSE
        SELECT p.idperiodo INTO v_period_id
        FROM academico.tbperiodos p
        WHERE p.estado = true AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
        LIMIT 1;
    END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT sr.idsolicitudrefuerzo,
               sr.fechahoracreacion                   AS fecha_hora,
               sr.idasignatura::TEXT                  AS asignatura_codigo,
               a.asignatura::TEXT                     AS asignatura_nombre,
               sr.motivo::TEXT                        AS tema,
               CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS docente,
               ts.tiposesion::TEXT                    AS tipo,
               esr.nombreestado::TEXT                 AS estado,
               CASE sr.diasemana_preferida
                   WHEN 1 THEN 'Lunes'
                   WHEN 2 THEN 'Martes'
                   WHEN 3 THEN 'Miercoles'
                   WHEN 4 THEN 'Jueves'
                   WHEN 5 THEN 'Viernes'
                   WHEN 6 THEN 'Sabado'
                   ELSE NULL
               END::TEXT                              AS franja_dia,
               fh.horainicio                          AS franja_inicio,
               fh.horariofin                          AS franja_fin
        FROM reforzamiento.tbsolicitudesrefuerzos sr
                 JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                      ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
                 JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
                 JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
                 JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
                 JOIN general.tbusuarios u ON u.idusuario = d.idusuario
                 LEFT JOIN academico.tbfranjashorarias fh
                           ON fh.idfranjahoraria = sr.idfranjahoraria_preferida
        WHERE sr.idestudiante = v_student_id
          AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
          AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
          AND (p_session_type_id IS NULL OR sr.idtiposesion = p_session_type_id)
          AND (p_subject_id IS NULL OR sr.idasignatura = p_subject_id)
          AND (p_search IS NULL OR p_search = ''
              OR a.asignatura ILIKE '%' || p_search || '%'
              OR sr.motivo ILIKE '%' || p_search || '%')
    )
    SELECT f.idsolicitudrefuerzo, f.fecha_hora, f.asignatura_codigo, f.asignatura_nombre,
           f.tema, f.docente, f.tipo, f.estado,
           COUNT(*) OVER()::BIGINT AS total_count,
           f.franja_dia, f.franja_inicio, f.franja_fin
    FROM filtered f
    ORDER BY f.fecha_hora DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict TjvUqbzkwqNV2eN5hlgrRdqQ0iPHB6bhb6TpbU8pam1eUdigCIuAjgLYKmSqvld

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict xwMAwzsP25BA6kJgRh2qbdigCccKT34JtLlX627ySlncaIzfG3YPgYXO4ptrf20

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
-- Name: fn_sl_ocupacion_horarios(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_ocupacion_horarios(p_filtro_texto text) RETURNS TABLE(pidocupacion integer, pidareatrabajo integer, pareatrabajo character varying, pnumeroarea character, pdiasemana text, pfecha date, phorainicio time without time zone, phorafin time without time zone, pdocente text, pmateria text, ptiposesion character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
        SELECT 
            v.pidocupacion,
            v.pidareatrabajo,
            v.pareatrabajo,
            v.pnumeroarea,
            v.pdiasemana,
            v.pfecha,
            v.phorainicio,
            v.phorafin,
            v.pdocente,
            v.pmateria,
            v.ptiposesion
        FROM reforzamiento.vw_ocupacion_horarios v
        WHERE (v.pareatrabajo ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pareatrabajo)
           OR v.pdocente ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pdocente)
           OR v.pmateria ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pmateria))
        ORDER BY v.pfecha DESC, v.phorainicio ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_ocupacion_horarios(p_filtro_texto text) OWNER TO sgra_backup;

--
-- Name: fn_sl_periodo_activo(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_periodo_activo() RETURNS TABLE(idperiodo integer, periodo character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT p.idperiodo, p.periodo::VARCHAR
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    ORDER BY p.fechainicio DESC
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_periodo_activo() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xwMAwzsP25BA6kJgRh2qbdigCccKT34JtLlX627ySlncaIzfG3YPgYXO4ptrf20

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8QB9JHl9NTVwpXDIg3kP2bzAPobYIINIAoL7ULBqsLBnVcnagGEzo5MLBx7nqHU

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
-- Name: fn_sl_recursos_por_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS TABLE(resource_type text, resource_url text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_request_owner_user_id integer;
BEGIN
    -- Validar que la solicitud pertenezca al estudiante autenticado
    SELECT e.idusuario
    INTO v_request_owner_user_id
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbestudiantes e ON e.idestudiante = sr.idestudiante
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND e.estado = true
    LIMIT 1;

    IF v_request_owner_user_id IS NULL THEN
        RAISE EXCEPTION 'La solicitud % no existe', p_request_id;
    END IF;

    IF v_request_owner_user_id <> p_user_id THEN
        RAISE EXCEPTION 'La solicitud % no pertenece al usuario autenticado', p_request_id;
    END IF;

    RETURN QUERY
    SELECT
        'STUDENT_FILE'::text AS resource_type,
        rs.urlarchivosolicitudrefuerzo::text AS resource_url
    FROM reforzamiento.tbrecursossolicitudesrefuerzos rs
    WHERE rs.idsolicitudrefuerzo = p_request_id
    UNION ALL
    SELECT
        CASE
            WHEN rp.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN 'VIRTUAL_LINK'::text
            ELSE 'TEACHER_RESOURCE'::text
        END AS resource_type,
        CASE
            WHEN rp.urlarchivorefuerzoprogramado LIKE 'virtual_link:%'
                THEN replace(rp.urlarchivorefuerzoprogramado, 'virtual_link:', '')::text
            ELSE rp.urlarchivorefuerzoprogramado::text
        END AS resource_url
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    JOIN reforzamiento.tbrecursosrefuerzosprogramados rp
      ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = true;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8QB9JHl9NTVwpXDIg3kP2bzAPobYIINIAoL7ULBqsLBnVcnagGEzo5MLBx7nqHU

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 2pa7eYRgpOFcgeS7hqv6jGwr0hlOnZC71pfiNVtigHKTDBx8nVm5yHlgunDBzlq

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
-- Name: fn_sl_refuerzo_areas_trabajo(integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_refuerzo_areas_trabajo(p_idusuario integer, p_idtipoareatrabajo integer, p_refuerzoprogramado integer) RETURNS TABLE(pidareatrabajo integer, pnumeroarea character, pdisponibilidad text, pcapacidad integer, pplanta smallint, pareatrabajo character varying)
    LANGUAGE plpgsql
    AS $$
declare
    v_idareacademica integer;
	v_horainicio time;
	v_horafin time;
	v_fechaprogramada date;
begin

    select idareaacademica
    into v_idareacademica
    from reforzamiento.tbgestorareastrabajos
    where idusuario = p_idusuario;

	select FH.horainicio, FH.horariofin, RP.fechaprogramadarefuerzo into v_horainicio, v_horafin, v_fechaprogramada
	from reforzamiento.tbrefuerzosprogramados RP 
	inner join academico.tbfranjashorarias FH on RP.idfranjahoraria = FH.idfranjahoraria
	where RP.idrefuerzoprogramado = p_refuerzoprogramado;

    return query
        select ATR.idareatrabajo, ATR.numeroarea, case when upper(trim(ATR.disponibilidad)) = 'D' then 'Disponibles' else 'Ocupado' end disponible, 
		ATR.capacidad, ATR.planta, ATR.areatrabajo
        from reforzamiento.tbareastrabajos ATR
        where ATR.idareaacademica = v_idareacademica
          and ATR.idtipoareatrabajo = p_idtipoareatrabajo
		  and upper(trim(ATR.disponibilidad)) = 'D'
		  and not exists (
				Select 1
				from reforzamiento.tbrefuerzospresenciales RPRE
				inner join reforzamiento.tbrefuerzosprogramados RPRO on RPRE.idrefuerzoprogramado = RPRO.idrefuerzoprogramado
				inner join academico.tbfranjashorarias FH on RPRO.idfranjahoraria = FH.idfranjahoraria
				where RPRE.idareatrabajo = ATR.idareatrabajo
				and RPRO.fechaprogramadarefuerzo = v_fechaprogramada
				and FH.horainicio < v_horafin and FH.horariofin > v_horainicio
		  )
        order by numeroarea ASC;
end;
$$;


ALTER FUNCTION reforzamiento.fn_sl_refuerzo_areas_trabajo(p_idusuario integer, p_idtipoareatrabajo integer, p_refuerzoprogramado integer) OWNER TO sgra_backup;

--
-- Name: fn_sl_refuerzo_presencial_areatrabajo(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_refuerzo_presencial_areatrabajo(p_userid integer) RETURNS TABLE(pidrefuerzopresencial integer, pidrefuerzoprogramado integer, pidtipoareatrabajo integer, phorainicio time without time zone, phorariofin time without time zone, pfechaprogramadarefuerzo date, ptiposesion character varying, pdocente text, pparticipantesesperados bigint, participantesconfirmados bigint)
    LANGUAGE plpgsql
    AS $$
declare v_idareacademica integer;
begin
	
	select idareaacademica into v_idareacademica
	from reforzamiento.tbgestorareastrabajos
	where idusuario = p_userid;

    return query
        select idrefuerzopresencial,
               idrefuerzoprogramado,
			   idtipoareatrabajo,
               horainicio,
               horariofin,
               fechaprogramadarefuerzo,
               tiposesion,
               docente,
               count(idparticipante)                                 participantesesperados,
               sum(case when participacion = true then 1 else 0 end) participantesconfirmados
        from reforzamiento.vw_refuerzo_presencial_areatrabajo
        where idareaacademica = v_idareacademica
		and idestadorefuerzoprogramado = 1
        group by idrefuerzopresencial, idrefuerzoprogramado, horainicio, horariofin,
                 fechaprogramadarefuerzo, tiposesion, docente,idtipoareatrabajo;
end;
$$;


ALTER FUNCTION reforzamiento.fn_sl_refuerzo_presencial_areatrabajo(p_userid integer) OWNER TO sgra_backup;

--
-- Name: fn_sl_reporte_detalles_asistencia(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_detalles_asistencia(p_periodo_id integer) RETURNS TABLE(session_id integer, student_name text, subject_name text, teacher_name text, session_date text, session_type text, attended boolean, duration text, notes text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.idrefuerzorealizado AS session_id,
        v.nombre_estudiante::TEXT AS student_name,
        v.asignatura::TEXT AS subject_name,
        v.nombre_docente::TEXT AS teacher_name,
        v.fecha_programada::TEXT AS session_date,
        v.tiposesion::TEXT AS session_type,
        v.asistencia AS attended,
        v.duracion::TEXT AS duration,
        v.observacion::TEXT AS notes
    FROM reforzamiento.vw_sl_base_asistencias_completa v
    WHERE v.idperiodo = p_periodo_id AND v.idestudiante IS NOT NULL
    ORDER BY v.fecha_programada DESC, v.nombre_estudiante ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_detalles_asistencia(p_periodo_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 2pa7eYRgpOFcgeS7hqv6jGwr0hlOnZC71pfiNVtigHKTDBx8nVm5yHlgunDBzlq

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qnpX6H4LVzLsQQAri94MTN5QBwim6q3UDd1yfSJyftcFASZW0CGNN73lhJVyjns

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
-- Name: fn_sl_reporte_detalles_solicitudes(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_detalles_solicitudes(p_periodo_id integer) RETURNS TABLE(request_id integer, created_at text, student_name text, subject_name text, teacher_name text, session_type text, status_name text, reason text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.idsolicitudrefuerzo AS request_id,
        v.fechahoracreacion::TEXT AS created_at,
        v.nombre_estudiante::TEXT AS student_name,
        v.asignatura::TEXT AS subject_name,
        v.nombre_docente::TEXT AS teacher_name,
        v.tiposesion::TEXT AS session_type,
        v.estado_solicitud::TEXT AS status_name,
        v.motivo::TEXT AS reason
    FROM reforzamiento.vw_sl_base_solicitudes_completa v
    WHERE v.idperiodo = p_periodo_id
    ORDER BY v.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_detalles_solicitudes(p_periodo_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qnpX6H4LVzLsQQAri94MTN5QBwim6q3UDd1yfSJyftcFASZW0CGNN73lhJVyjns

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 2JdnKjH4dAoo6puRTk91qWcybs8egkze6VjEBeepGbeFRzheU1YgYQMLaVFI2gf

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
-- Name: fn_sl_reporte_preview_asignatura(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(asignatura text, "totalMateria" bigint, pendientes bigint, gestionadas bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.asignatura::TEXT,
        COUNT(v.idsolicitudrefuerzo)::BIGINT AS "totalMateria",
        COALESCE(SUM(CASE WHEN v.estado_solicitud = 'Pendiente' THEN 1 ELSE 0 END), 0)::BIGINT AS pendientes,
        COALESCE(SUM(CASE WHEN v.estado_solicitud != 'Pendiente' THEN 1 ELSE 0 END), 0)::BIGINT AS gestionadas
    FROM reforzamiento.vw_sl_base_solicitudes v
    WHERE v.idperiodo = p_periodo_id
      -- Aquí se aplican los filtros dinámicos que envíe tu backend
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idasignatura, v.asignatura 
    ORDER BY "totalMateria" DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 2JdnKjH4dAoo6puRTk91qWcybs8egkze6VjEBeepGbeFRzheU1YgYQMLaVFI2gf

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict PTnfbLgQWNbKwRDvNEMJTobzrttH6SIfHVJW3BLiJkxqLXT7HuxTNkXj4eoId6D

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
-- Name: fn_sl_reporte_preview_curso(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(curso text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        (CASE v.semestre
            WHEN 1 THEN '1er Semestre' WHEN 2 THEN '2do Semestre'
            WHEN 3 THEN '3er Semestre' WHEN 4 THEN '4to Semestre'
            WHEN 5 THEN '5to Semestre' WHEN 6 THEN '6to Semestre'
            WHEN 7 THEN '7mo Semestre' WHEN 8 THEN '8vo Semestre'
            WHEN 9 THEN '9no Semestre' WHEN 10 THEN '10mo Semestre'
            ELSE CONCAT(v.semestre::text, 'to Semestre')
        END)::TEXT AS curso,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true  THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS asistencia,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = false THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS inasistencia
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.semestre
    ORDER BY v.semestre;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict PTnfbLgQWNbKwRDvNEMJTobzrttH6SIfHVJW3BLiJkxqLXT7HuxTNkXj4eoId6D

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict GNwpOCecHGtkvfuPOh9RCRE15S0RVqaz7loeCRoYf4i6frlFihB35EbisdZxOZs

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
-- Name: fn_sl_reporte_preview_docente(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(docente text, sesiones bigint, estudiantes bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        TRIM(u.nombres || ' ' || u.apellidos)::TEXT        AS docente,
        COUNT(DISTINCT rp.idrefuerzoprogramado)::BIGINT    AS sesiones,
        COUNT(DISTINCT sr.idestudiante)::BIGINT            AS estudiantes
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbdocentes d
        ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u
        ON u.idusuario = d.idusuario
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
        ON drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN reforzamiento.tbrefuerzosprogramados rp
        ON rp.idrefuerzoprogramado = drp.idrefuerzoprogramado
    WHERE (p_periodo_id IS NULL OR sr.idperiodo = p_periodo_id)
      AND (p_date_from IS NULL OR rp.fechaprogramadarefuerzo::timestamp >= p_date_from)
      AND (p_date_to   IS NULL OR rp.fechaprogramadarefuerzo::timestamp <= p_date_to)
    GROUP BY d.iddocente, u.nombres, u.apellidos
    ORDER BY docente;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict GNwpOCecHGtkvfuPOh9RCRE15S0RVqaz7loeCRoYf4i6frlFihB35EbisdZxOZs

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dU4bb8AcFAZXta2kDMELdgtdPyReAZtMdMhVxZ6mbjArnIQegtnyaFihtfdb3RR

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
-- Name: fn_sl_reporte_preview_estudiante(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(estudiante text, solicitudes bigint, materia_refuerzo text, asistencia text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        CONCAT(v.nombres, ' ', v.apellidos)::TEXT AS estudiante,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        (SELECT v2.asignatura::TEXT
         FROM reforzamiento.vw_sl_base_solicitudes_completa v2
         WHERE v2.idestudiante = v.idestudiante
           AND v2.idperiodo = p_periodo_id
         GROUP BY v2.idasignatura, v2.asignatura
         ORDER BY COUNT(*) DESC LIMIT 1) AS materia_refuerzo,
        COALESCE(CONCAT(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true THEN 1 END)
            / NULLIF(COUNT(v.idasistencia), 0), 1)::text, '%'), '0%')::TEXT AS asistencia
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idestudiante, v.nombres, v.apellidos
    ORDER BY solicitudes DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dU4bb8AcFAZXta2kDMELdgtdPyReAZtMdMhVxZ6mbjArnIQegtnyaFihtfdb3RR

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FvITTJ5fm8Kcbj0oapORcXWuw1S8fyA22nCX9L2PZM332hlgYcWcRLLUW9Ul2HJ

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
-- Name: fn_sl_reporte_preview_estudiante_por_materia(integer, text, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante_por_materia(p_periodo_id integer, p_asignatura text, p_date_from timestamp without time zone DEFAULT NULL::timestamp without time zone, p_date_to timestamp without time zone DEFAULT NULL::timestamp without time zone) RETURNS TABLE(estudiante text, solicitudes bigint, materia_refuerzo text, asistencia text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        CONCAT(v.nombres, ' ', v.apellidos)::TEXT,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT,
        p_asignatura::TEXT,
        COALESCE(
            CONCAT(
                ROUND(
                    100.0 * COUNT(CASE WHEN v.asistencia = true THEN 1 END)
                    / NULLIF(COUNT(v.idasistencia), 0),
                1)::text,
            '%'),
        '0%')::TEXT
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND UPPER(v.asignatura) = UPPER(p_asignatura)
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to   IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idestudiante, v.nombres, v.apellidos
    ORDER BY solicitudes DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante_por_materia(p_periodo_id integer, p_asignatura text, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- Name: fn_sl_reporte_preview_materia(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(asignatura text, "totalMateria" bigint, pendientes bigint, gestionadas bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.asignatura::TEXT AS asignatura,
        COUNT(v.idsolicitudrefuerzo)::BIGINT AS "totalMateria",
        COUNT(CASE WHEN v.estado_solicitud ILIKE '%pendiente%' THEN 1 END)::BIGINT AS pendientes,
        COUNT(CASE WHEN v.estado_solicitud NOT ILIKE '%pendiente%' THEN 1 END)::BIGINT AS gestionadas
    FROM reforzamiento.vw_sl_base_solicitudes_completa v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idasignatura, v.asignatura
    ORDER BY "totalMateria" DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FvITTJ5fm8Kcbj0oapORcXWuw1S8fyA22nCX9L2PZM332hlgYcWcRLLUW9Ul2HJ

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vgD56ns98dPXmYYQ9n6nueeHxkiBGEuNfJ0agJaxtp7ucd1oewsnZkX5iUxhIxH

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
-- Name: fn_sl_reporte_preview_paralelo(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(paralelo text, materia text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.paralelo::TEXT AS paralelo,
        v.asignatura::TEXT AS materia,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true  THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS asistencia,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = false THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS inasistencia
    FROM reforzamiento.vw_sl_base_asistencias_completa v
    WHERE v.idperiodo = p_periodo_id AND v.paralelo IS NOT NULL
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idparalelo, v.paralelo, v.idasignatura, v.asignatura
    ORDER BY v.paralelo, v.asignatura;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vgD56ns98dPXmYYQ9n6nueeHxkiBGEuNfJ0agJaxtp7ucd1oewsnZkX5iUxhIxH

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Be3W0gCpAFcqYNE4Rtel8EDTQq2Yhppfy73oIvXI7YFCw3jBuVFtNV7izx5I8OA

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
-- Name: fn_sl_reporte_preview_paralelo_curso(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone DEFAULT NULL::timestamp without time zone, p_date_to timestamp without time zone DEFAULT NULL::timestamp without time zone) RETURNS TABLE(curso text, paralelo text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        a.semestre::TEXT AS curso,
        pr.paralelo::TEXT AS paralelo,
        COUNT(DISTINCT sr.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        
        -- Cálculo de % de Asistencia
        ROUND(
            COALESCE(
                (COUNT(CASE WHEN ar.asistencia = TRUE THEN 1 END) * 100.0) 
                / NULLIF(COUNT(ar.idasistencia), 0), 
                0
            ), 2
        ) AS asistencia,
        
        -- Cálculo de % de Inasistencia
        ROUND(
            COALESCE(
                (COUNT(CASE WHEN ar.asistencia = FALSE THEN 1 END) * 100.0) 
                / NULLIF(COUNT(ar.idasistencia), 0), 
                0
            ), 2
        ) AS inasistencia

    FROM reforzamiento.tbsolicitudesrefuerzos sr
    
    -- Unir con asignaturas para obtener el semestre (curso)
    JOIN academico.tbasignaturas a 
        ON a.idasignatura = sr.idasignatura
        
    -- Unir con matrículas y detalle para ubicar el paralelo exacto del estudiante en esa asignatura
    JOIN academico.tbmatriculas m 
        ON m.idestudiante = sr.idestudiante 
       AND m.idperiodo = sr.idperiodo 
       AND m.estado = true
    JOIN academico.tbdetallematricula dm 
        ON dm.idmatricula = m.idmatricula 
       AND dm.idasignatura = sr.idasignatura 
       AND dm.estado = true
    JOIN academico.tbparalelos pr 
        ON pr.idparalelo = dm.idparalelo
        
    -- Unir con participantes y sus asistencias para el cálculo final
    LEFT JOIN reforzamiento.tbparticipantes part 
        ON part.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    LEFT JOIN reforzamiento.tbasistenciasrefuerzos ar 
        ON ar.idparticipante = part.idparticipante

    -- Filtros
    WHERE sr.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR sr.fechahoracreacion >= p_date_from)
      AND (p_date_to   IS NULL OR sr.fechahoracreacion <= p_date_to)

    -- Agrupación por curso (semestre) y paralelo
    GROUP BY 
        a.semestre, 
        pr.paralelo
    ORDER BY 
        a.semestre, 
        pr.paralelo;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Be3W0gCpAFcqYNE4Rtel8EDTQq2Yhppfy73oIvXI7YFCw3jBuVFtNV7izx5I8OA

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict R0IFfwxIQmchpP3F8Li1CfhV2HGISfnt93qcixBTrfQBbBz4Xbax2ls35vigHd7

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
-- Name: fn_sl_resumen_solicitud_notif(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) RETURNS TABLE(request_id integer, student_name text, student_email text, teacher_name text, teacher_email text, subject_name text, course_name text, parallel_name text, reason text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        sr.idsolicitudrefuerzo                                     AS request_id,
        CONCAT(us.nombres,' ',us.apellidos)::text                  AS student_name,
        us.correo::text                                            AS student_email,
        CONCAT(ud.nombres,' ',ud.apellidos)::text                  AS teacher_name,
        ud.correo::text                                            AS teacher_email,
        a.asignatura::text                                         AS subject_name,
        a.semestre::text                                           AS course_name,   -- ajusta si difiere
        par.paralelo::text                                   AS parallel_name, -- ajusta si difiere
        COALESCE(sr.motivo,'')::text                               AS reason
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbestudiantes e      ON sr.idestudiante = e.idestudiante
    JOIN general.tbusuarios us          ON e.idusuario = us.idusuario
    JOIN academico.tbdocentes d         ON sr.iddocente = d.iddocente
    JOIN general.tbusuarios ud          ON d.idusuario = ud.idusuario
    JOIN academico.tbasignaturas a      ON sr.idasignatura = a.idasignatura
	JOIN academico.tbclases clas        ON a.idasignatura = clas.idasignatura
    JOIN academico.tbparalelos par      ON clas.idparalelo = par.idparalelo      -- ajusta si corresponde
    WHERE sr.idsolicitudrefuerzo = p_request_id
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict R0IFfwxIQmchpP3F8Li1CfhV2HGISfnt93qcixBTrfQBbBz4Xbax2ls35vigHd7

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict sMPXPOHn34r3qteoZtP0Lc9PqzIQL1IK2QdTvKHQcCWuG0NWXlaul3tZWvKvCyB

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
-- Name: fn_sl_sesiones_anteriores_estudiante_ui(integer, integer, integer, boolean); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer DEFAULT 1, p_size integer DEFAULT 10, p_only_attended boolean DEFAULT false) RETURNS TABLE(idrefuerzorealizado integer, asistencia boolean, duracion time without time zone, observacion text, idsolicitudrefuerzo integer, fecha_solicitud timestamp without time zone, asignatura text, temario text, unidad smallint, docente text, tipo text, total_count bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_offset     INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT
            rr.idrefuerzorealizado,
            ar.asistencia,
            rr.duracion,
            rr.observacion::TEXT                                AS observacion,
            sr.idsolicitudrefuerzo,
            sr.fechahoracreacion                                AS fecha_solicitud,
            a.asignatura::TEXT                                  AS asignatura,
            sr.motivo::TEXT                                     AS temario,
            a.semestre                                          AS unidad,
            CONCAT(u.nombres, ' ', u.apellidos)::TEXT          AS docente,
            ts.tiposesion::TEXT                                 AS tipo
FROM reforzamiento.tbasistenciasrefuerzos ar
JOIN reforzamiento.tbparticipantes p
    ON p.idparticipante = ar.idparticipante
JOIN reforzamiento.tbrefuerzosprogramados rp
    ON rp.idrefuerzoprogramado = ar.idrefuerzoprogramado   -- ✅ ar SÍ tiene idrefuerzoprogramado
JOIN reforzamiento.tbrefuerzosrealizados rr
    ON rr.idrefuerzoprogramado = rp.idrefuerzoprogramado   -- ✅ relación indirecta

        JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
            ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado
        JOIN reforzamiento.tbsolicitudesrefuerzos sr
            ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
        JOIN academico.tbasignaturas a
            ON a.idasignatura = sr.idasignatura
        JOIN academico.tbdocentes d
            ON d.iddocente = sr.iddocente
        JOIN general.tbusuarios u
            ON u.idusuario = d.idusuario
        JOIN reforzamiento.tbtipossesiones ts
            ON ts.idtiposesion = sr.idtiposesion
        WHERE p.idestudiante = v_student_id
          AND rr.estado = 'F'
          AND drp.estado = true
          AND (NOT p_only_attended OR ar.asistencia = true)
    )
    SELECT
        f.idrefuerzorealizado,
        f.asistencia,
        f.duracion,
        f.observacion,
        f.idsolicitudrefuerzo,
        f.fecha_solicitud,
        f.asignatura,
        f.temario,
        f.unidad,
        f.docente,
        f.tipo,
        COUNT(*) OVER()::BIGINT AS total_count
    FROM filtered f
    ORDER BY f.fecha_solicitud DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer, p_size integer, p_only_attended boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict sMPXPOHn34r3qteoZtP0Lc9PqzIQL1IK2QdTvKHQcCWuG0NWXlaul3tZWvKvCyB

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jWCvH47LKUYR968g4ufkrzGo86lNjhXkLtiWWmcXc9s4wh4RMpCBX1w7FPgJDfh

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
-- Name: fn_sl_teacher_active_sessions(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, start_time time without time zone, end_time time without time zone, modality text, estimated_duration time without time zone, status_name text, session_type text, participant_count integer, virtual_link text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (rp.idrefuerzoprogramado)
           rp.idrefuerzoprogramado::INT,
           a.asignatura::TEXT,
           rp.fechaprogramadarefuerzo::DATE,
           fh.horainicio::TIME,
           fh.horariofin::TIME,
           m.modalidad::TEXT,
           rp.duracionestimado::TIME,
           est.estadorefuerzoprogramado::TEXT,
           ts.tiposesion::TEXT,
           (SELECT COUNT(*)::INT
              FROM reforzamiento.tbdetallesrefuerzosprogramadas dd
             WHERE dd.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT,
           (
               SELECT CASE
                        WHEN r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'virtual_link:', ''))
                        WHEN r.urlarchivorefuerzoprogramado LIKE 'link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'link:', ''))
                        ELSE r.urlarchivorefuerzoprogramado
                      END::TEXT
               FROM reforzamiento.tbrecursosrefuerzosprogramados r
               WHERE r.idrefuerzoprogramado = rp.idrefuerzoprogramado
                 AND (r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' OR r.urlarchivorefuerzoprogramado LIKE 'link:%')
               LIMIT 1
           )
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est
      ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
    JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
    JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE doc.idusuario = p_user_id
      AND LOWER(est.estadorefuerzoprogramado) IN ('espera espacio', 'reprogramado', 'programado')
    ORDER BY rp.idrefuerzoprogramado DESC, rp.fechaprogramadarefuerzo ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict jWCvH47LKUYR968g4ufkrzGo86lNjhXkLtiWWmcXc9s4wh4RMpCBX1w7FPgJDfh

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict SsubB3WTSU06iM1NbAU9ncmbVkhcBEBwjzxmsU0XuxUdO48EBgrqN9kdsnkf2cP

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
-- Name: fn_sl_teacher_availability(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) RETURNS TABLE(availability_id integer, day_of_week smallint, time_slot_id integer, start_time time without time zone, end_time time without time zone)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id INTEGER;
BEGIN
    SELECT iddocente INTO v_docente_id
    FROM academico.tbdocentes
    WHERE idusuario = p_userid AND estado = TRUE
    LIMIT 1;

    IF v_docente_id IS NULL THEN
        RETURN;
    END IF;

    RETURN QUERY
    SELECT
        d.iddisponibilidad,
        d.diasemana,
        d.idfranjahoraria,
        f.horainicio,
        f.horariofin
    FROM reforzamiento.tbdisponibilidaddocente d
    JOIN academico.tbfranjashorarias f ON f.idfranjahoraria = d.idfranjahoraria
    WHERE d.iddocente = v_docente_id
      AND d.idperiodo = p_periodid
      AND d.estado = TRUE
    ORDER BY d.diasemana, f.horainicio;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SsubB3WTSU06iM1NbAU9ncmbVkhcBEBwjzxmsU0XuxUdO48EBgrqN9kdsnkf2cP

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict WhmsgfelsfekO5wjnxfzl4O3GKHaxnpRQzX1QVzycFjcDu2MwR3I7BfGmKLRn2N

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
-- Name: fn_sl_teacher_availability_for_student(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) RETURNS TABLE(day_of_week smallint, time_slot_id integer, start_time time without time zone, end_time time without time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        d.diasemana,
        d.idfranjahoraria,
        f.horainicio,
        f.horariofin
    FROM reforzamiento.tbdisponibilidaddocente d
    JOIN academico.tbfranjashorarias f ON f.idfranjahoraria = d.idfranjahoraria
    WHERE d.iddocente = p_teacherid
      AND d.idperiodo = p_periodid
      AND d.estado = TRUE
    ORDER BY d.diasemana, f.horainicio;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WhmsgfelsfekO5wjnxfzl4O3GKHaxnpRQzX1QVzycFjcDu2MwR3I7BfGmKLRn2N

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eIOf9KssF4r89wjHSewZm9ZneKi6d7fpA4RByXSqiuVKdtja1MCEqq6wlDDPkD7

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
-- Name: fn_sl_teacher_incoming_requests_count(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_total BIGINT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN 0;
    END IF;

    SELECT COUNT(*)
    INTO v_total
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    WHERE sr.iddocente = v_teacher_id
      AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id);

    RETURN COALESCE(v_total, 0);
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict eIOf9KssF4r89wjHSewZm9ZneKi6d7fpA4RByXSqiuVKdtja1MCEqq6wlDDPkD7

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict wJTx8crdL2PJ6jVvIuqca9D4lXa6CxYP3q4ObS3ctW6h2miNxJiTQpI3cRUN6Ao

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
-- Name: fn_sl_teacher_incoming_requests_page(integer, integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) RETURNS TABLE(request_id integer, student_name text, subject_name text, session_type text, reason text, status_name text, status_id integer, created_at timestamp without time zone, session_type_id integer, participant_count integer, preferred_day_name text, preferred_start_time time without time zone, preferred_end_time time without time zone)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_offset     INT;
BEGIN
    SELECT iddocente INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN RETURN; END IF;

    v_offset := GREATEST((p_page - 1) * p_size, 0);

    RETURN QUERY
    SELECT sr.idsolicitudrefuerzo::INT,
           CONCAT(u.nombres, ' ', u.apellidos)::TEXT,
           a.asignatura::TEXT,
           ts.tiposesion::TEXT,
           sr.motivo::TEXT,
           est.nombreestado::TEXT,
           est.idestadosolicitudrefuerzo::INT,
           sr.fechahoracreacion::TIMESTAMP,
           sr.idtiposesion::INT,
           (SELECT COUNT(*)::INT
            FROM reforzamiento.tbparticipantes p
            WHERE p.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)::INT,
           CASE sr.diasemana_preferida
               WHEN 1 THEN 'Lunes'
               WHEN 2 THEN 'Martes'
               WHEN 3 THEN 'Miercoles'
               WHEN 4 THEN 'Jueves'
               WHEN 5 THEN 'Viernes'
               WHEN 6 THEN 'Sabado'
               ELSE NULL
           END::TEXT,
           fh.horainicio,
           fh.horariofin
    FROM reforzamiento.tbsolicitudesrefuerzos sr
             JOIN academico.tbestudiantes e ON sr.idestudiante = e.idestudiante
             JOIN general.tbusuarios u ON e.idusuario = u.idusuario
             JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
             JOIN reforzamiento.tbtipossesiones ts ON sr.idtiposesion = ts.idtiposesion
             JOIN reforzamiento.tbestadossolicitudesrefuerzos est
                  ON sr.idestadosolicitudrefuerzo = est.idestadosolicitudrefuerzo
             LEFT JOIN academico.tbfranjashorarias fh
                       ON fh.idfranjahoraria = sr.idfranjahoraria_preferida
    WHERE sr.iddocente = v_teacher_id
      AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
    ORDER BY sr.fechahoracreacion DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict wJTx8crdL2PJ6jVvIuqca9D4lXa6CxYP3q4ObS3ctW6h2miNxJiTQpI3cRUN6Ao

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict s9wmmmr0zp4TAmw2PIGCgnowJ0QMaYNYAvMknZPIbgI47RQVP7P6zvtC1H04x4S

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
-- Name: fn_sl_teacher_session_attendance(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(idasistencia integer, idparticipante integer, student_name text, asistencia boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT a.idasistencia::INT,
           a.idparticipante::INT,
           CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS student_name,
           a.asistencia
    FROM reforzamiento.tbasistenciasrefuerzos a
    JOIN reforzamiento.tbparticipantes p ON a.idparticipante = p.idparticipante
    JOIN academico.tbestudiantes e ON p.idestudiante = e.idestudiante
    JOIN general.tbusuarios u ON e.idusuario = u.idusuario
    WHERE a.idrefuerzoprogramado = p_scheduled_id
    ORDER BY u.apellidos, u.nombres;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict s9wmmmr0zp4TAmw2PIGCgnowJ0QMaYNYAvMknZPIbgI47RQVP7P6zvtC1H04x4S

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FN5EaovtU7INhJ5IlWlIPb8usMTs2j1bqZreAhUwyuigW3SvSaXESagDOaLzDKy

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
-- Name: fn_sl_teacher_session_history_count(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_total BIGINT;
BEGIN
    SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)
    INTO v_total
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE doc.idusuario = p_user_id
      AND LOWER(est.estadorefuerzoprogramado) = 'realizado';

    RETURN COALESCE(v_total, 0);
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FN5EaovtU7INhJ5IlWlIPb8usMTs2j1bqZreAhUwyuigW3SvSaXESagDOaLzDKy

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict xTiUOwNt9rGTlxBX6NlGYKLDO5QSDCTC4tT5kOhK9nFedhEGb1YmGekJ4cZh5xd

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
-- Name: fn_sl_teacher_session_history_detail_attendance(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer) RETURNS TABLE(idparticipante integer, student_name text, asistencia boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT p.idparticipante::INT,
           CONCAT(u.nombres, ' ', u.apellidos)::TEXT,
           a.asistencia
    FROM reforzamiento.tbasistenciasrefuerzos a
    JOIN reforzamiento.tbparticipantes p ON a.idparticipante = p.idparticipante
    JOIN academico.tbestudiantes e ON p.idestudiante = e.idestudiante
    JOIN general.tbusuarios u ON e.idusuario = u.idusuario
    WHERE a.idrefuerzoprogramado = p_scheduled_id
    ORDER BY u.apellidos, u.nombres;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xTiUOwNt9rGTlxBX6NlGYKLDO5QSDCTC4tT5kOhK9nFedhEGb1YmGekJ4cZh5xd

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict wjR97pjnYxgxHh5MJOCv30iqegClDwFF1Ca32S8YwM3cIXj6ye0GVKKcPc7F0T1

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
-- Name: fn_sl_teacher_session_history_detail_base(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, modalidad text, time_slot text, session_type text, status_name text, estimated_duration time without time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (rp.idrefuerzoprogramado)
           rp.idrefuerzoprogramado::INT,
           a.asignatura::TEXT,
           rp.fechaprogramadarefuerzo::DATE,
           m.modalidad::TEXT,
           CONCAT(fh.horainicio::text, ' - ', fh.horariofin::text)::TEXT,
           ts.tiposesion::TEXT,
           est.estadorefuerzoprogramado::TEXT,
           rp.duracionestimado::TIME
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
    JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
    JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE rp.idrefuerzoprogramado = p_scheduled_id
      AND doc.idusuario = p_user_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict wjR97pjnYxgxHh5MJOCv30iqegClDwFF1Ca32S8YwM3cIXj6ye0GVKKcPc7F0T1

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict SckespXK6w2R9w9UN92E1O0cg8wv0PVx72A6TzI0NqoSBZ9BxLblg8PRnPEXQ8E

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
-- Name: fn_sl_teacher_session_history_detail_performed(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) RETURNS TABLE(observacion text, duracion time without time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT rr.observacion, rr.duracion
    FROM reforzamiento.tbrefuerzosrealizados rr
    WHERE rr.idrefuerzoprogramado = p_scheduled_id
    ORDER BY rr.idrefuerzorealizado DESC
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SckespXK6w2R9w9UN92E1O0cg8wv0PVx72A6TzI0NqoSBZ9BxLblg8PRnPEXQ8E

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZzeZ6qFpEt9um5Tjos6CGgcVSvdYZaMYiPKSO9C12pC6m4mXH5zSFvEWWot5Hzd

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
-- Name: fn_sl_teacher_session_history_detail_resources(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) RETURNS TABLE(resource_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT r.urlarchivorefuerzoprogramado
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%';
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZzeZ6qFpEt9um5Tjos6CGgcVSvdYZaMYiPKSO9C12pC6m4mXH5zSFvEWWot5Hzd

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 0ydckheSe7FedO5tN9sqxkyH7gPk1qquUXCfZmKSaYHohDv2Q10ecAbHifR7jje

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
-- Name: fn_sl_teacher_session_history_detail_virtual_links(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer) RETURNS TABLE(link_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT CASE
             WHEN r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'virtual_link:', ''))
             WHEN r.urlarchivorefuerzoprogramado LIKE 'link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'link:', ''))
             ELSE r.urlarchivorefuerzoprogramado
           END::TEXT
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND (r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' OR r.urlarchivorefuerzoprogramado LIKE 'link:%')
    ORDER BY r.idrecursorefuerzoprogramado DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 0ydckheSe7FedO5tN9sqxkyH7gPk1qquUXCfZmKSaYHohDv2Q10ecAbHifR7jje

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qBhTfCZPgTTcjDQSnTaLXFJfsacTa5hftSOqlL1jtdsrbh6FuIUNt6g9hcwRJg1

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
-- Name: fn_sl_teacher_session_history_page(integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, modalidad text, estimated_duration time without time zone, time_slot text, status_name text, session_type text, request_count integer, total_participants integer, attended_count integer, resource_count integer)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_offset INT;
BEGIN
    v_offset := GREATEST((p_page - 1) * p_size, 0);

    RETURN QUERY
    SELECT q.scheduled_id,
           q.subject_name,
           q.scheduled_date,
           q.modalidad,
           q.estimated_duration,
           q.time_slot,
           q.status_name,
           q.session_type,
           q.request_count,
           q.total_participants,
           q.attended_count,
           q.resource_count
    FROM (
        SELECT DISTINCT ON (rp.idrefuerzoprogramado)
               rp.idrefuerzoprogramado::INT AS scheduled_id,
               a.asignatura::TEXT AS subject_name,
               rp.fechaprogramadarefuerzo::DATE AS scheduled_date,
               m.modalidad::TEXT AS modalidad,
               rp.duracionestimado::TIME AS estimated_duration,
               CONCAT(fh.horainicio::text, ' - ', fh.horariofin::text)::TEXT AS time_slot,
               est.estadorefuerzoprogramado::TEXT AS status_name,
               ts.tiposesion::TEXT AS session_type,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbdetallesrefuerzosprogramadas dd
                 WHERE dd.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT AS request_count,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbasistenciasrefuerzos att
                 WHERE att.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT AS total_participants,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbasistenciasrefuerzos att
                 WHERE att.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   AND att.asistencia = TRUE)::INT AS attended_count,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbrecursosrefuerzosprogramados r
                 WHERE r.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
                   AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%')::INT AS resource_count
        FROM reforzamiento.tbrefuerzosprogramados rp
        JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
        JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
        JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
        JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
        JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
        JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
        JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
        JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
        WHERE doc.idusuario = p_user_id
          AND LOWER(est.estadorefuerzoprogramado) = 'realizado'
        ORDER BY rp.idrefuerzoprogramado DESC, rp.fechaprogramadarefuerzo DESC
    ) q
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qBhTfCZPgTTcjDQSnTaLXFJfsacTa5hftSOqlL1jtdsrbh6FuIUNt6g9hcwRJg1

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict BTEBQlXTX8CmKvkVNpdAIYQkqNv6vSG2yp1kzv74Xugufo5pDkGcRtAwpQaexwV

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
-- Name: fn_sl_teacher_session_links(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(link_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT CASE
             WHEN r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'virtual_link:', ''))
             WHEN r.urlarchivorefuerzoprogramado LIKE 'link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'link:', ''))
             ELSE r.urlarchivorefuerzoprogramado
           END::TEXT
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND (r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' OR r.urlarchivorefuerzoprogramado LIKE 'link:%')
    ORDER BY r.idrecursorefuerzoprogramado DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict BTEBQlXTX8CmKvkVNpdAIYQkqNv6vSG2yp1kzv74Xugufo5pDkGcRtAwpQaexwV

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict diJwvCfnHktKe0nLyeSPwRSKEFf82fcFC4wKVbLZhSvr9TdiazW9QjfQJfiwPuL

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
-- Name: fn_sl_teacher_session_request_resources(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(resource_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT DISTINCT rr.urlarchivosolicitudrefuerzo::TEXT
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    JOIN reforzamiento.tbrecursossolicitudesrefuerzos rr
      ON rr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
    WHERE d.idrefuerzoprogramado = p_scheduled_id
    ORDER BY rr.urlarchivosolicitudrefuerzo::TEXT;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict diJwvCfnHktKe0nLyeSPwRSKEFf82fcFC4wKVbLZhSvr9TdiazW9QjfQJfiwPuL

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict N62OZqGIRzZFzcV7PTgqfC08PS4kq8YN9rOg38QeeNUly3uMbedhXvKWvDWh4wC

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
-- Name: fn_sl_teacher_session_resources(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(resource_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT r.urlarchivorefuerzoprogramado::TEXT
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%'
    ORDER BY r.idrecursorefuerzoprogramado DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict N62OZqGIRzZFzcV7PTgqfC08PS4kq8YN9rOg38QeeNUly3uMbedhXvKWvDWh4wC

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict woNpdgvMHjawthN8TwsMet8kB5XHGo5P43ZwSdTfgksdeX1xNSRTBBU4vHfz10N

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
-- Name: fn_teacher_owns_session(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_count INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN FALSE;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
      ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    WHERE d.idrefuerzoprogramado = p_scheduled_id
      AND sr.iddocente = v_teacher_id;

    RETURN COALESCE(v_count, 0) > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict woNpdgvMHjawthN8TwsMet8kB5XHGo5P43ZwSdTfgksdeX1xNSRTBBU4vHfz10N

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 1jvypp2gfjB162nnOgfmOJOLRmfCAbYx7kaD0dIa8zYGTNkSFqHVHwde9Hf7suZ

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
-- Name: fn_tg_auditoriadatos_tbasistenciasrefuerzos(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbasistenciasrefuerzos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_idauditacceso integer;
    v_idusuario     integer;
    v_accion        text;
Begin
    v_idauditacceso := current_setting('mi_app.idauditacceso', true)::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;

    v_accion = tg_op;

    if (v_accion = 'UPDATE') then
        if new.asistencia != old.asistencia then
            insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                    datosnuevos, datosantiguos)
            values (v_idusuario, v_idauditacceso, new.idasistencia, concat(tg_table_schema, '.', tg_table_name),
                    v_accion, jsonb_build_object('asistencia', new.asistencia),
                    jsonb_build_object('asistencia', old.asistencia));
        end if;
        return new;
    end if;

    if (v_accion = 'INSERT') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario, v_idauditacceso, new.idasistencia, concat(tg_table_schema, '.', tg_table_name), v_accion,
                jsonb_build_object('asistencia', new.asistencia), null);
        return new;
    end if;

    if (v_accion = 'DELETE') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario, v_idauditacceso, old.idasistencia, concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                null,
                jsonb_build_object('asistencia', old.asistencia));
        return old;
    end if;

	return null;

End;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbasistenciasrefuerzos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbdetallesrefuerzosprogramadas(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbdetallesrefuerzosprogramadas() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado != OLD.estado) OR
           (NEW.idsolicitudrefuerzo  IS DISTINCT FROM OLD.idsolicitudrefuerzo) OR
           (NEW.idrefuerzoprogramado IS DISTINCT FROM OLD.idrefuerzoprogramado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.iddetallerefuerzoprogramado,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'iddetallerefuerzoprogramado',
                    to_jsonb(OLD) - 'iddetallerefuerzoprogramado');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.iddetallerefuerzoprogramado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'iddetallerefuerzoprogramado', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.iddetallerefuerzoprogramado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'iddetallerefuerzoprogramado');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbdetallesrefuerzosprogramadas() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbestadosrefuerzosprogramados(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadosrefuerzosprogramados() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estadorefuerzoprogramado != OLD.estadorefuerzoprogramado) OR
           (NEW.estado                   != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idestadorefuerzoprogramado,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idestadorefuerzoprogramado',
                    to_jsonb(OLD) - 'idestadorefuerzoprogramado');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idestadorefuerzoprogramado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idestadorefuerzoprogramado', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idestadorefuerzoprogramado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idestadorefuerzoprogramado');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadosrefuerzosprogramados() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbestadossolicitudesrefuerzos(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadossolicitudesrefuerzos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.nombreestado != OLD.nombreestado) OR
           (NEW.estado       != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idestadosolicitudrefuerzo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idestadosolicitudrefuerzo',
                    to_jsonb(OLD) - 'idestadosolicitudrefuerzo');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idestadosolicitudrefuerzo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idestadosolicitudrefuerzo', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idestadosolicitudrefuerzo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idestadosolicitudrefuerzo');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadossolicitudesrefuerzos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbparticipantes(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbparticipantes() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_idauditacceso integer;
    v_idusuario     integer;
    v_accion        text;
Begin
    v_idauditacceso := current_setting('mi_app.idauditacceso', true)::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;

    v_accion = tg_op;

    if (v_accion = 'UPDATE') then
        if new.participacion != old.participacion then
            insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                    datosnuevos, datosantiguos)
            values (v_idusuario, v_idauditacceso, new.idparticipante, concat(tg_table_schema, '.', tg_table_name),
                    v_accion, jsonb_build_object('participacion', new.participacion),
                    jsonb_build_object('participacion', old.participacion));
        end if;
        return new;
    end if;

    if (v_accion = 'DELETE') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario, v_idauditacceso, old.idparticipante, concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                null,
                jsonb_build_object('participacion', old.participacion));
        return old;
    end if;

	return null;

End;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbparticipantes() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbrefuerzospresenciales(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzospresenciales() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_idauditacceso integer;
    v_idusuario     integer;
    v_accion        text;
Begin
    v_idauditacceso := current_setting('mi_app.idauditacceso', true)::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion = tg_op;

    if (v_accion = 'UPDATE') then
        if (new.estado != old.estado) or (new.idtipoareatrabajo != old.idtipoareatrabajo) or
           (new.idareatrabajo is distinct from old.idareatrabajo) then
            insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                    datosnuevos, datosantiguos)
            values (v_idusuario, v_idauditacceso, new.idrefuerzopresencial, concat(tg_table_schema, '.', tg_table_name),
                    v_accion,
                    to_jsonb(new) - 'idrefuerzopresencial',
                    to_jsonb(old) - 'idrefuerzopresencial');
        end if;
        return new;
    end if;

    if (v_accion = 'INSERT') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario,v_idauditacceso, new.idrefuerzopresencial, concat(tg_table_schema, '.', tg_table_name),
                v_accion,
                to_jsonb(new) - 'idrefuerzopresencial'
                   , null);
        return new;
    end if;

    if (v_accion = 'DELETE') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario,v_idauditacceso, old.idrefuerzopresencial, concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME),
                v_accion,
                null,
                to_jsonb(old) - 'idrefuerzopresencial');
        return old;
    end if;

    return null;

End;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzospresenciales() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbrefuerzosprogramados(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosprogramados() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_idauditacceso integer;
    v_idusuario     integer;
    v_accion        text;
Begin
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;

    v_accion = tg_op;

    if (v_accion = 'UPDATE') then
        if (new.duracionestimado != old.duracionestimado) or (new.idmodalidad != old.idmodalidad) or
           (new.motivo is distinct from old.motivo) or
           (new.idestadorefuerzoprogramado != old.idestadorefuerzoprogramado) or
           (new.idtiposesion != old.idtiposesion) or (new.idfranjahoraria != old.idfranjahoraria) or
           (new.fechaprogramadarefuerzo != old.fechaprogramadarefuerzo) then
            insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                    datosnuevos, datosantiguos)
            values (v_idusuario,v_idauditacceso, new.idrefuerzoprogramado, concat(tg_table_schema, '.', tg_table_name),
                    v_accion,
                    to_jsonb(new) - 'idrefuerzoprogramado' - 'fechacreacion',
                    to_jsonb(old) - 'idrefuerzoprogramado' - 'fechacreacion');
        end if;
        return new;
    end if;

    if (v_accion = 'INSERT') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario, v_idauditacceso, new.idrefuerzoprogramado, concat(tg_table_schema, '.', tg_table_name),
                v_accion,
                to_jsonb(new) - 'idrefuerzoprogramado' - 'fechacreacion'
                   , null);
        return new;
    end if;

    if (v_accion = 'DELETE') then
        insert into seguridad.tbauditoriadatos (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion,
                                                datosnuevos, datosantiguos)
        values (v_idusuario, v_idauditacceso, old.idrefuerzoprogramado, concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME),
                v_accion,
                null,
                to_jsonb(old) - 'idrefuerzoprogramado' - 'fechacreacion');
        return old;
    end if;

    return null;

End;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosprogramados() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbrefuerzosrealizados(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosrealizados() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.duracion    != OLD.duracion)  OR
           (NEW.observacion != OLD.observacion) OR
           (NEW.estado      != OLD.estado)    OR
           (NEW.idrefuerzoprogramado IS DISTINCT FROM OLD.idrefuerzoprogramado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idrefuerzorealizado,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idrefuerzorealizado',
                    to_jsonb(OLD) - 'idrefuerzorealizado');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idrefuerzorealizado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idrefuerzorealizado', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idrefuerzorealizado,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idrefuerzorealizado');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosrealizados() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbsolicitudesrefuerzos(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbsolicitudesrefuerzos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.motivo IS DISTINCT FROM OLD.motivo) OR
           (NEW.idestadosolicitudrefuerzo IS DISTINCT FROM OLD.idestadosolicitudrefuerzo) OR
           (NEW.idtiposesion  IS DISTINCT FROM OLD.idtiposesion) OR
           (NEW.idperiodo     IS DISTINCT FROM OLD.idperiodo)    OR
           (NEW.idestudiante  IS DISTINCT FROM OLD.idestudiante) OR
           (NEW.idasignatura  IS DISTINCT FROM OLD.idasignatura) OR
           (NEW.iddocente     IS DISTINCT FROM OLD.iddocente) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idsolicitudrefuerzo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idsolicitudrefuerzo' - 'fechahoracreacion',
                    to_jsonb(OLD) - 'idsolicitudrefuerzo' - 'fechahoracreacion');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idsolicitudrefuerzo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idsolicitudrefuerzo' - 'fechahoracreacion', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idsolicitudrefuerzo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idsolicitudrefuerzo' - 'fechahoracreacion');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbsolicitudesrefuerzos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbtiposareastrabajos(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtiposareastrabajos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.tipoareatrabajo != OLD.tipoareatrabajo) OR
           (NEW.estado          != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idtipoareatrabajo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idtipoareatrabajo',
                    to_jsonb(OLD) - 'idtipoareatrabajo');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idtipoareatrabajo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idtipoareatrabajo', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idtipoareatrabajo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idtipoareatrabajo');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtiposareastrabajos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbtipossesiones(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtipossesiones() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.tiposesion != OLD.tiposesion) OR
           (NEW.estado     != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idtiposesion,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idtiposesion',
                    to_jsonb(OLD) - 'idtiposesion');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idtiposesion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idtiposesion', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idtiposesion,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idtiposesion');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtipossesiones() OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_accept_request(integer, integer, date, integer, integer, time without time zone, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_accept_request(
        p_user_id,
        p_request_id,
        p_scheduled_date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration,
        p_reason,
        NULL
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 1jvypp2gfjB162nnOgfmOJOLRmfCAbYx7kaD0dIa8zYGTNkSFqHVHwde9Hf7suZ

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HHPeh1uEJacgMLLT5jsgLBuWKVgAzPaa0tooProrTjq770UTik6dps0p7ecoI2J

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
-- Name: fn_tx_teacher_accept_request(integer, integer, text, integer, integer, text, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_accept_request(
        p_user_id,
        p_request_id,
        p_scheduled_date::date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration::time,
        p_reason,
        NULL
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HHPeh1uEJacgMLLT5jsgLBuWKVgAzPaa0tooProrTjq770UTik6dps0p7ecoI2J

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9pbNoS88hIPTeAG2aKxbN0pIhgdXXZASIFPA5Vx1BdO0xQ05ax6YvpJ9k96fiIA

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
-- Name: fn_tx_teacher_accept_request(integer, integer, date, integer, integer, time without time zone, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_pending_id INT;
    v_accepted_id INT;
    v_modality_name TEXT;
    v_scheduled_status_id INT;
    v_session_type_id INT;
    v_scheduled_id INT;
    v_participant_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro docente activo para el usuario indicado';
        RETURN;
    END IF;

    v_pending_id := reforzamiento.fn_get_request_status_id('Pendiente');

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
          AND idestadosolicitudrefuerzo = v_pending_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR',
            'Solicitud no encontrada, no pertenece a este docente o no esta en estado Pendiente';
        RETURN;
    END IF;

    v_accepted_id := reforzamiento.fn_get_request_status_id('Aceptada');

    SELECT LOWER(modalidad)
    INTO v_modality_name
    FROM academico.tbmodalidades
    WHERE idmodalidad = p_modality_id;

    IF v_modality_name LIKE '%virtual%' THEN
        v_scheduled_status_id := reforzamiento.fn_get_scheduled_status_id('Programado');
    ELSE
        v_scheduled_status_id := reforzamiento.fn_get_scheduled_status_id('Espera espacio');
    END IF;

    SELECT idtiposesion
    INTO v_session_type_id
    FROM reforzamiento.tbsolicitudesrefuerzos
    WHERE idsolicitudrefuerzo = p_request_id;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_accepted_id
     WHERE idsolicitudrefuerzo = p_request_id;

    INSERT INTO reforzamiento.tbrefuerzosprogramados (
        idtiposesion,
        idmodalidad,
        idfranjahoraria,
        fechaprogramadarefuerzo,
        duracionestimado,
        motivo,
        fechacreacion,
        idestadorefuerzoprogramado
    )
    VALUES (
        v_session_type_id,
        p_modality_id,
        p_time_slot_id,
        p_scheduled_date,
        p_estimated_duration,
        p_reason,
        NOW(),
        v_scheduled_status_id
    )
    RETURNING idrefuerzoprogramado INTO v_scheduled_id;

    INSERT INTO reforzamiento.tbdetallesrefuerzosprogramadas (
        idsolicitudrefuerzo,
        idrefuerzoprogramado,
        estado
    ) VALUES (
        p_request_id,
        v_scheduled_id,
        TRUE
    );

    FOR v_participant_id IN
        SELECT idparticipante
        FROM reforzamiento.tbparticipantes
        WHERE idsolicitudrefuerzo = p_request_id
          AND participacion = TRUE
    LOOP
        INSERT INTO reforzamiento.tbasistenciasrefuerzos (
            idrefuerzoprogramado,
            idparticipante,
            asistencia
        ) VALUES (
            v_scheduled_id,
            v_participant_id,
            FALSE
        );
    END LOOP;

    IF p_work_area_type_id IS NOT NULL THEN
        INSERT INTO reforzamiento.tbrefuerzospresenciales (
            idrefuerzoprogramado,
            idtipoareatrabajo,
            estado
        ) VALUES (
            v_scheduled_id,
            p_work_area_type_id,
            TRUE
        );
    END IF;

    RETURN QUERY SELECT v_scheduled_id, 'ACCEPTED', 'Solicitud aceptada y sesion programada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9pbNoS88hIPTeAG2aKxbN0pIhgdXXZASIFPA5Vx1BdO0xQ05ax6YvpJ9k96fiIA

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict MFKkmPfU1k361dnefq2bBqLOVUsvudcf9tx1F8VrnejiV4d1JyMXoPEsYt8C2fZ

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
-- Name: fn_tx_teacher_accept_request(integer, integer, text, integer, integer, text, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_accept_request(
        p_user_id,
        p_request_id,
        p_scheduled_date::date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration::time,
        p_reason,
        p_work_area_type_id
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict MFKkmPfU1k361dnefq2bBqLOVUsvudcf9tx1F8VrnejiV4d1JyMXoPEsYt8C2fZ

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict LwKgHR8qg7uuFDRdfTGlnexRmoo90Tv85POicgJY6FFZP5T40Qz0qf2iBlgBbke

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
-- Name: fn_tx_teacher_add_link(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_add_link(p_user_id integer, p_scheduled_id integer, p_url text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    INSERT INTO reforzamiento.tbrecursosrefuerzosprogramados (
        idrefuerzoprogramado,
        urlarchivorefuerzoprogramado
    ) VALUES (
        p_scheduled_id,
        p_url
    );

    RETURN QUERY SELECT p_scheduled_id, 'LINK_ADDED', 'Enlace agregado correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_add_link(p_user_id integer, p_scheduled_id integer, p_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_add_resource(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_add_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    INSERT INTO reforzamiento.tbrecursosrefuerzosprogramados (
        idrefuerzoprogramado,
        urlarchivorefuerzoprogramado
    ) VALUES (
        p_scheduled_id,
        p_file_url
    );

    RETURN QUERY SELECT p_scheduled_id, 'RESOURCE_ADDED', 'Recurso adjuntado correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_add_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_cancel_session(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_scheduled_id INT;
    v_cancel_scheduled_id INT;
    v_cancel_request_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro docente activo para el usuario indicado';
        RETURN;
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'Solicitud no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    SELECT d.idrefuerzoprogramado
    INTO v_scheduled_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = TRUE
    LIMIT 1;

    IF v_scheduled_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro sesion programada activa para esta solicitud';
        RETURN;
    END IF;

    v_cancel_scheduled_id := reforzamiento.fn_get_scheduled_status_id('Cancelado');
    v_cancel_request_id := reforzamiento.fn_get_request_status_id('Cancelada');

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idestadorefuerzoprogramado = v_cancel_scheduled_id
     WHERE idrefuerzoprogramado = v_scheduled_id;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_cancel_request_id
     WHERE idsolicitudrefuerzo IN (
         SELECT d.idsolicitudrefuerzo
         FROM reforzamiento.tbdetallesrefuerzosprogramadas d
         WHERE d.idrefuerzoprogramado = v_scheduled_id
     );

    RETURN QUERY SELECT v_scheduled_id, 'CANCELLED', 'Sesion cancelada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LwKgHR8qg7uuFDRdfTGlnexRmoo90Tv85POicgJY6FFZP5T40Qz0qf2iBlgBbke

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZUtOZ1qpW8FGQDZfBiZA3IFUuaa0hcZpTkad1ISdzhdltzrhzeKVeStCZS1VMDQ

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
-- Name: fn_tx_teacher_delete_link(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_delete_link(p_user_id integer, p_scheduled_id integer, p_url text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rows INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    DELETE FROM reforzamiento.tbrecursosrefuerzosprogramados
    WHERE idrefuerzoprogramado = p_scheduled_id
      AND (
          urlarchivorefuerzoprogramado = p_url
          OR urlarchivorefuerzoprogramado = ('link:' || p_url)
          OR urlarchivorefuerzoprogramado = ('virtual_link:' || p_url)
      );

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_delete_link(p_user_id integer, p_scheduled_id integer, p_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_delete_resource(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_delete_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rows INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    DELETE FROM reforzamiento.tbrecursosrefuerzosprogramados
    WHERE idrefuerzoprogramado = p_scheduled_id
      AND urlarchivorefuerzoprogramado = p_file_url;

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_delete_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_mark_attendance(integer, integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_mark_attendance(p_user_id integer, p_scheduled_id integer, p_performed_id integer, p_attendances jsonb) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    FOR r IN
        SELECT *
        FROM jsonb_to_recordset(p_attendances) AS x(participantId INT, attended BOOLEAN)
    LOOP
        IF EXISTS (
            SELECT 1
            FROM reforzamiento.tbasistenciasrefuerzos
            WHERE idparticipante = r.participantId
              AND idrefuerzorealizado = p_performed_id
        ) THEN
            UPDATE reforzamiento.tbasistenciasrefuerzos
               SET asistencia = COALESCE(r.attended, FALSE)
             WHERE idparticipante = r.participantId
               AND idrefuerzorealizado = p_performed_id;
        ELSE
            INSERT INTO reforzamiento.tbasistenciasrefuerzos (
                asistencia,
                idparticipante,
                idrefuerzorealizado
            ) VALUES (
                COALESCE(r.attended, FALSE),
                r.participantId,
                p_performed_id
            );
        END IF;
    END LOOP;

    RETURN QUERY SELECT p_performed_id, 'ATTENDANCE_MARKED', 'Asistencia registrada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_mark_attendance(p_user_id integer, p_scheduled_id integer, p_performed_id integer, p_attendances jsonb) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_register_result(integer, integer, text, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_register_result(p_user_id integer, p_scheduled_id integer, p_observation text, p_duration text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_performed_id INT;
    v_completed_id INT;
    v_request_id INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM reforzamiento.tbrefuerzosrealizados
        WHERE idrefuerzoprogramado = p_scheduled_id
    ) THEN
        UPDATE reforzamiento.tbrefuerzosrealizados
           SET observacion = p_observation,
               duracion = p_duration::time,
               estado = 'F'
         WHERE idrefuerzoprogramado = p_scheduled_id
        RETURNING idrefuerzorealizado INTO v_performed_id;
    ELSE
        INSERT INTO reforzamiento.tbrefuerzosrealizados (
            duracion,
            observacion,
            estado,
            idrefuerzoprogramado
        ) VALUES (
            p_duration::time,
            p_observation,
            'F',
            p_scheduled_id
        )
        RETURNING idrefuerzorealizado INTO v_performed_id;
    END IF;

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idestadorefuerzoprogramado = reforzamiento.fn_get_scheduled_status_id('Realizado')
     WHERE idrefuerzoprogramado = p_scheduled_id;

    SELECT idsolicitudrefuerzo
    INTO v_request_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas
    WHERE idrefuerzoprogramado = p_scheduled_id
    LIMIT 1;

    IF v_request_id IS NOT NULL THEN
        v_completed_id := reforzamiento.fn_get_request_status_id('Completada');
        UPDATE reforzamiento.tbsolicitudesrefuerzos
           SET idestadosolicitudrefuerzo = v_completed_id
         WHERE idsolicitudrefuerzo = v_request_id;
    END IF;

    RETURN v_performed_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_register_result(p_user_id integer, p_scheduled_id integer, p_observation text, p_duration text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_reject_request(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_pending_id INT;
    v_rejected_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro docente activo para el usuario indicado';
        RETURN;
    END IF;

    v_pending_id := reforzamiento.fn_get_request_status_id('Pendiente');

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
          AND idestadosolicitudrefuerzo = v_pending_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR',
            'Solicitud no encontrada, no pertenece a este docente o no esta en estado Pendiente';
        RETURN;
    END IF;

    v_rejected_id := reforzamiento.fn_get_request_status_id('Rechazada');

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_rejected_id
     WHERE idsolicitudrefuerzo = p_request_id;

    RETURN QUERY SELECT p_request_id, 'REJECTED', 'Solicitud rechazada';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZUtOZ1qpW8FGQDZfBiZA3IFUuaa0hcZpTkad1ISdzhdltzrhzeKVeStCZS1VMDQ

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eNcHHWc2VVG9PXu7nKayPjJXa9zmgNIP8jggG1BF5RhikMntb8BmdlV6yo7bk8D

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, date, integer, integer, time without time zone, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_reschedule_request(
        p_user_id,
        p_request_id,
        p_scheduled_date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration,
        p_reason,
        NULL
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict eNcHHWc2VVG9PXu7nKayPjJXa9zmgNIP8jggG1BF5RhikMntb8BmdlV6yo7bk8D

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gSAZ7BSH4iIiXhX29mfxknqZPJ7olugeM2NC45VvzNbWIkHiNjJ24FzbrOlvuGJ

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, text, integer, integer, text, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_reschedule_request(
        p_user_id,
        p_request_id,
        p_scheduled_date::date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration::time,
        p_reason,
        NULL
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gSAZ7BSH4iIiXhX29mfxknqZPJ7olugeM2NC45VvzNbWIkHiNjJ24FzbrOlvuGJ

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict PgcPMur3n8MVRRHj42nRMIyN8xKOT4sk6MgtJrmz6OGpy4TAGANemq7P9xhpTsX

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, date, integer, integer, time without time zone, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$

DECLARE
    v_teacher_id INT;
    v_accepted_id INT;
    v_scheduled_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro docente activo para el usuario indicado';
        RETURN;
    END IF;

    v_accepted_id := reforzamiento.fn_get_request_status_id('Aceptada');

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
          AND idestadosolicitudrefuerzo = v_accepted_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR',
            'Solicitud no encontrada, no pertenece a este docente o no esta en estado Aceptada';
        RETURN;
    END IF;

    SELECT d.idrefuerzoprogramado
    INTO v_scheduled_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = TRUE
    LIMIT 1;

    IF v_scheduled_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro sesion programada para esta solicitud';
        RETURN;
    END IF;

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idfranjahoraria = p_time_slot_id,
           idmodalidad = p_modality_id,
           fechaprogramadarefuerzo = p_scheduled_date,
           duracionestimado = p_estimated_duration,
           motivo = p_reason
     WHERE idrefuerzoprogramado = v_scheduled_id;

    IF p_work_area_type_id IS NOT NULL THEN
        IF EXISTS (
            SELECT 1
            FROM reforzamiento.tbrefuerzospresenciales
            WHERE idrefuerzoprogramado = v_scheduled_id
        ) THEN
            UPDATE reforzamiento.tbrefuerzospresenciales
               SET idtipoareatrabajo = p_work_area_type_id,
			   idareatrabajo = null
             WHERE idrefuerzoprogramado = v_scheduled_id;

			 UPDATE reforzamiento.tbrefuerzosprogramados
			 set idestadorefuerzoprogramado = 1
			 WHERE idrefuerzoprogramado = v_scheduled_id;
        ELSE
            INSERT INTO reforzamiento.tbrefuerzospresenciales (
                idrefuerzoprogramado,
                idtipoareatrabajo,
                estado
            ) VALUES (
                v_scheduled_id,
                p_work_area_type_id,
                TRUE
            );
        END IF;
    END IF;

    RETURN QUERY SELECT v_scheduled_id, 'RESCHEDULED', 'Sesion reprogramada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict PgcPMur3n8MVRRHj42nRMIyN8xKOT4sk6MgtJrmz6OGpy4TAGANemq7P9xhpTsX

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict VsMoo1Snk8yXzUyPp0kxH9UBxC1afg5zdyjMRCVUG3LWarr3LZZdO0C500vXGCE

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, text, integer, integer, text, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_reschedule_request(
        p_user_id,
        p_request_id,
        p_scheduled_date::date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration::time,
        p_reason,
        p_work_area_type_id
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict VsMoo1Snk8yXzUyPp0kxH9UBxC1afg5zdyjMRCVUG3LWarr3LZZdO0C500vXGCE

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qdVx6FlzdbB6bvfGDdedJz8bavt8jleRoFWxi2gfVXue6Fof0gvTS0S5EnjEkCR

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
-- Name: fn_tx_teacher_save_availability(integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id INTEGER;
    slot         JSONB;
BEGIN
    -- Resolver iddocente desde idusuario
    SELECT iddocente INTO v_docente_id
    FROM academico.tbdocentes
    WHERE idusuario = p_userid AND estado = TRUE
    LIMIT 1;

    IF v_docente_id IS NULL THEN
        RETURN QUERY SELECT 0, 'ERROR'::TEXT, 'Docente no encontrado para el usuario'::TEXT;
        RETURN;
    END IF;

    -- Validar que el periodo existe
    IF NOT EXISTS (SELECT 1 FROM academico.tbperiodos WHERE idperiodo = p_periodid) THEN
        RETURN QUERY SELECT 0, 'ERROR'::TEXT, 'Periodo no encontrado'::TEXT;
        RETURN;
    END IF;

    -- Borrar slots existentes del docente para ese periodo
    DELETE FROM reforzamiento.tbdisponibilidaddocente
    WHERE iddocente = v_docente_id AND idperiodo = p_periodid;

    -- Insertar nuevos slots
    FOR slot IN SELECT * FROM jsonb_array_elements(p_slots)
    LOOP
        INSERT INTO reforzamiento.tbdisponibilidaddocente
            (iddocente, idperiodo, diasemana, idfranjahoraria, estado)
        VALUES (
            v_docente_id,
            p_periodid,
            (slot->>'dayOfWeek')::SMALLINT,
            (slot->>'timeSlotId')::INTEGER,
            TRUE
        )
        ON CONFLICT (iddocente, idperiodo, diasemana, idfranjahoraria) DO NOTHING;
    END LOOP;

    RETURN QUERY SELECT v_docente_id, 'OK'::TEXT, 'Disponibilidad guardada correctamente'::TEXT;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qdVx6FlzdbB6bvfGDdedJz8bavt8jleRoFWxi2gfVXue6Fof0gvTS0S5EnjEkCR

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dBNbuBJT0ZKmSJkcIWGwGcaiRpjyfOrNmj0I0oPDf6kvdpIciposkzuNL1iF8p9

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
-- Name: fn_tx_teacher_update_session_attendance(integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_update_session_attendance(p_user_id integer, p_scheduled_id integer, p_attendances jsonb) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    FOR r IN
        SELECT *
        FROM jsonb_to_recordset(p_attendances) AS x(participantId INT, attended BOOLEAN)
    LOOP
        UPDATE reforzamiento.tbasistenciasrefuerzos
           SET asistencia = COALESCE(r.attended, FALSE)
         WHERE idrefuerzoprogramado = p_scheduled_id
           AND idparticipante = r.participantId;
    END LOOP;

    RETURN QUERY SELECT p_scheduled_id, 'ATTENDANCE_UPDATED', 'Asistencia actualizada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_update_session_attendance(p_user_id integer, p_scheduled_id integer, p_attendances jsonb) OWNER TO sgra_backup;

--
-- Name: fn_up_cancelar_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER; v_status_name TEXT; v_cancel_status_id INTEGER; v_rows INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;
    IF v_student_id IS NULL THEN RAISE EXCEPTION 'Estudiante no encontrado para el usuario %', p_user_id; END IF;

    IF NOT EXISTS (SELECT 1 FROM reforzamiento.tbsolicitudesrefuerzos sr
        WHERE sr.idsolicitudrefuerzo = p_request_id AND sr.idestudiante = v_student_id) THEN
        RAISE EXCEPTION 'La solicitud no pertenece al estudiante';
    END IF;

    SELECT esr.nombreestado INTO v_status_name
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idsolicitudrefuerzo = p_request_id;

    IF v_status_name NOT IN ('Pendiente') THEN
        RAISE EXCEPTION 'No se puede cancelar una solicitud en estado "%"', v_status_name;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_cancel_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Cancelada' AND esr.estado = true LIMIT 1;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_cancel_status_id
    WHERE idsolicitudrefuerzo = p_request_id AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dBNbuBJT0ZKmSJkcIWGwGcaiRpjyfOrNmj0I0oPDf6kvdpIciposkzuNL1iF8p9

-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict XxpiamDh32ufZzeujNwFVPjopZwVFQLyXcnsQyqNyoTVEqjZQkO523ZaJHPn3p6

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
-- Name: fn_up_confirmar_disponibilidad_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_confirmar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
    v_student_id INT;
    v_updated_rows INT;
BEGIN

    SELECT idestudiante INTO v_student_id
    FROM academico.tbestudiantes 
    WHERE idusuario = p_user_id LIMIT 1;

    IF v_student_id IS NULL THEN
        v_student_id := p_user_id;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Aceptada' 
      AND esr.estado = true
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'No se encontró el estado "Confirmada" en la tabla de estados.';
    END IF;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_status_id
    WHERE idsolicitudrefuerzo = p_request_id
      AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_updated_rows = ROW_COUNT;

    RETURN v_updated_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_confirmar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- Name: fn_up_rechazar_disponibilidad_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_rechazar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
    v_student_id INT;
    v_updated_rows INT;
BEGIN

    SELECT idestudiante INTO v_student_id
    FROM academico.tbestudiantes 
    WHERE idusuario = p_user_id LIMIT 1;

    IF v_student_id IS NULL THEN
        v_student_id := p_user_id;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Rechazada'
      AND esr.estado = true
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'No se encontró el estado "Rechazada" en la tabla de estados.';
    END IF;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_status_id
    WHERE idsolicitudrefuerzo = p_request_id
      AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_updated_rows = ROW_COUNT;

    RETURN v_updated_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_rechazar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- Name: fn_up_responder_invitacion_grupal(integer, integer, boolean); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_rows       INTEGER;
BEGIN
    -- Obtener el ID del estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN false;
    END IF;

    -- Verificar que el registro existe, pertenece al estudiante y está pendiente
    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbparticipantes p
        WHERE p.idparticipante = p_participant_id
          AND p.idestudiante = v_student_id
          AND p.participacion = false
    ) THEN
        RETURN false;
    END IF;

    IF p_accept THEN
        -- Aceptar: marcar participacion = true
        UPDATE reforzamiento.tbparticipantes
        SET participacion = true
        WHERE idparticipante = p_participant_id
          AND idestudiante = v_student_id;

        GET DIAGNOSTICS v_rows = ROW_COUNT;
        RETURN v_rows > 0;
    ELSE
        -- Rechazar: eliminar el registro
        DELETE FROM reforzamiento.tbparticipantes
        WHERE idparticipante = p_participant_id
          AND idestudiante = v_student_id;

        GET DIAGNOSTICS v_rows = ROW_COUNT;
        RETURN v_rows > 0;
    END IF;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict XxpiamDh32ufZzeujNwFVPjopZwVFQLyXcnsQyqNyoTVEqjZQkO523ZaJHPn3p6

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict B63awP7SM57wL2qnddoWbvFgo7YGGWNK7mLQbhVetIh5X0ETzEwWum3jB3MiETW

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
-- Name: fn_credenciales_batch(integer); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_credenciales_batch(p_idrol integer DEFAULT NULL::integer) RETURNS TABLE(idusuario_r integer, nombreusuario_r character varying, correo_r character varying, exito_r boolean, mensaje_r text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rec           RECORD;
    v_nombreusuario character varying;
    v_mensaje       text;
    v_exito         boolean;
BEGIN
    FOR v_rec IN
        SELECT DISTINCT u.idusuario, ur.idrol
        FROM general.tbusuarios u
        JOIN seguridad.tbusuariosroles ur ON u.idusuario = ur.idusuario
        WHERE ur.estado = true
          AND (p_idrol IS NULL OR ur.idrol = p_idrol)
          AND NOT EXISTS (
              SELECT 1 FROM seguridad.tbaccesos a
              WHERE a.idusuario = u.idusuario
          )
        ORDER BY u.idusuario
    LOOP
        CALL seguridad.sp_in_credenciales_nuevo_usuario(
            v_rec.idusuario,
            v_rec.idrol,
            v_nombreusuario,
            v_mensaje,
            v_exito
        );

        idusuario_r     := v_rec.idusuario;
        nombreusuario_r := v_nombreusuario;
        correo_r        := (SELECT correo FROM general.tbusuarios WHERE idusuario = v_rec.idusuario);
        exito_r         := v_exito;
        mensaje_r       := v_mensaje;
        RETURN NEXT;
    END LOOP;
END;
$$;


ALTER FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict B63awP7SM57wL2qnddoWbvFgo7YGGWNK7mLQbhVetIh5X0ETzEwWum3jB3MiETW

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Et88rxMg244cI4cqSzVIjJKzgDspBUfSU9kMnSx0HzadQq7XyKxoM6OWtODfV4C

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
-- Name: fn_credenciales_batch(character varying); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_credenciales_batch(p_nombre_rol character varying DEFAULT NULL::character varying) RETURNS TABLE(idusuario_r integer, nombreusuario_r character varying, correo_r character varying, exito_r boolean, mensaje_r text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rec           RECORD;
    v_nombreusuario character varying;
    v_mensaje       text;
    v_exito         boolean;
BEGIN
    FOR v_rec IN
        SELECT DISTINCT u.idusuario, r.rol AS nombre_rol
        FROM general.tbusuarios u
        JOIN seguridad.tbusuariosroles ur ON u.idusuario = ur.idusuario
        JOIN seguridad.tbroles r ON ur.idrol = r.idrol
        WHERE ur.estado = true
          AND (p_nombre_rol IS NULL OR lower(trim(r.rol)) = lower(trim(p_nombre_rol)))
          AND NOT EXISTS (
              SELECT 1 FROM seguridad.tbaccesos a
              WHERE a.idusuario = u.idusuario
          )
        ORDER BY u.idusuario
    LOOP
        CALL seguridad.sp_in_credenciales_nuevo_usuario(
            v_rec.idusuario,
            v_rec.nombre_rol,
            v_nombreusuario,
            v_mensaje,
            v_exito
        );

        idusuario_r     := v_rec.idusuario;
        nombreusuario_r := v_nombreusuario;
        correo_r        := (SELECT correo FROM general.tbusuarios WHERE idusuario = v_rec.idusuario);
        exito_r         := v_exito;
        mensaje_r       := v_mensaje;
        RETURN NEXT;
    END LOOP;
END;
$$;


ALTER FUNCTION seguridad.fn_credenciales_batch(p_nombre_rol character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Et88rxMg244cI4cqSzVIjJKzgDspBUfSU9kMnSx0HzadQq7XyKxoM6OWtODfV4C

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict RSzDC0IRGeDmpBnJspO7li5M9P5v430wLbi3OMkjajIoqpqqqxoIkUPCPzwQ8cy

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
-- Name: fn_generar_nombreusuario(text, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) RETURNS character varying
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_nombres_arr   text[];
    v_apellidos_arr text[];
    v_base          text;
    v_candidato     character varying(50);
    v_contador      integer := 0;
    v_existe        integer;
BEGIN
    -- Separar nombres y apellidos por espacio
    v_nombres_arr   := string_to_array(trim(p_nombres), ' ');
    v_apellidos_arr := string_to_array(trim(p_apellidos), ' ');

    -- Base: primera letra de primer nombre + primer apellido normalizado
    v_base := left(seguridad.fn_normalizar_texto(v_nombres_arr[1]), 1)
           || seguridad.fn_normalizar_texto(v_apellidos_arr[1]);

    -- Si hay segundo apellido, agrega su inicial
    IF array_length(v_apellidos_arr, 1) >= 2 THEN
        v_base := v_base || left(seguridad.fn_normalizar_texto(v_apellidos_arr[2]), 1);
    END IF;

    -- Verificar unicidad e iterar con contador si hay colisión
    LOOP
        IF v_contador = 0 THEN
            v_candidato := v_base;
        ELSE
            v_candidato := v_base || v_contador::text;
        END IF;

        SELECT count(*) INTO v_existe
        FROM seguridad.tbaccesos
        WHERE lower(nombreusuario) = lower(v_candidato);

        EXIT WHEN v_existe = 0;
        v_contador := v_contador + 1;
    END LOOP;

    RETURN v_candidato;
END;
$$;


ALTER FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict RSzDC0IRGeDmpBnJspO7li5M9P5v430wLbi3OMkjajIoqpqqqxoIkUPCPzwQ8cy

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict LsKEujWLItlGGxF2WgstsQLDt2fqZIe9X0M3g5Uy5RgDURAgHy7UDDF5EFEiUbl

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
-- Name: fn_get_config_correo_activa(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) RETURNS TABLE(servidorsmtp text, puertosmtp integer, ssl boolean, correoemisor text, contrasenaaplicacion text, nombreremitente text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        c.servidorsmtp::text,
        c.puertosmtp,
        c.ssl,
        c.correoemisor::text,
        pgp_sym_decrypt(dearmor(c.contrasenaaplicacion), p_master_key)::text,
        c.nombreremitente::text
    FROM seguridad.tbconfiguracionescorreos c
    WHERE c.estado = true
    LIMIT 1;
END;
$$;


ALTER FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LsKEujWLItlGGxF2WgstsQLDt2fqZIe9X0M3g5Uy5RgDURAgHy7UDDF5EFEiUbl

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 46tLCzZWgouJHe3UDVQKKWn7jtaMrScHSNId4m1qenQk4moFvXTcYeFUpmckjlS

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
-- Name: fn_get_server_credential(integer, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) RETURNS TABLE(db_usuario character varying, db_password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'seguridad', 'public'
    AS $$
BEGIN
  RETURN QUERY
  SELECT
    CASE
      WHEN gu.usuario ILIKE 'l\_%' ESCAPE '\' THEN gu.usuario::varchar
      ELSE ('l_' || gu.usuario)::varchar
    END AS db_usuario,
    public.pgp_sym_decrypt(public.dearmor(gu.contrasena), p_master_key)::text AS db_password
  FROM seguridad.tbusuariosgestionusuarios ug
  JOIN seguridad.tbgestionusuarios gu
    ON gu.idgusuario = ug.idgusuario
  WHERE ug.idusuario = p_idusuario
    AND ug.estado = TRUE
    AND gu.estado = TRUE
  ORDER BY ug.idusuariogusuario DESC
  LIMIT 1;

  -- Si no existe, devuelve 0 filas (backend maneja "no sincronizadas").
END;
$$;


ALTER FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 46tLCzZWgouJHe3UDVQKKWn7jtaMrScHSNId4m1qenQk4moFvXTcYeFUpmckjlS

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict SVHGxSK5wfiqsGG79N6e8JLuakTbCAfKceFKz9QkSCKZq8geaaf1yeeoDhphEBC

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
-- Name: fn_normalizar_texto(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_normalizar_texto(p_texto text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
BEGIN
    RETURN lower(
        translate(
            trim(p_texto),
            'áàäâãÁÀÄÂÃéèëêÉÈËÊíìïîÍÌÏÎóòöôõÓÒÖÔÕúùüûÚÙÜÛñÑçÇ ',
            'aaaaaaaaaaaeeeeeeeeiiiiiiiioooooooooouuuuuuuunncc_'
        )
    );
END;
$$;


ALTER FUNCTION seguridad.fn_normalizar_texto(p_texto text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SVHGxSK5wfiqsGG79N6e8JLuakTbCAfKceFKz9QkSCKZq8geaaf1yeeoDhphEBC

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict c1yzqKG7tW7xAC94iiNPLxtuzzej7AW8hVxJ2d5ytSn8h1lidR3VD1E088ws5yc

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
-- Name: fn_sl_auditoriaacceso(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_auditoriaacceso() RETURNS TABLE(aidauditoriaacceso integer, ausuario character varying, adireccionip character varying, anavegador text, afechaacceso timestamp without time zone, afechacierre timestamp without time zone, aaccion character varying, aso character varying, asesion text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select AA.idauditoriaacceso,
               GU.usuario usuario,
               AA.direccionip,
               AA.navegador,
               AA.fechaacceso,
               AA.fechacierre,
               AA.accion,
               AA.so,
               AA.sesion
        from seguridad.tbauditoriaacceso AA
                 inner join seguridad.tbusuariosgestionusuarios UGU on UGU.idusuario = AA.idusuario
                 inner join seguridad.tbgestionusuarios GU on GU.idgusuario = UGU.idgusuario
        order by fechaacceso DESC;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_auditoriaacceso() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict c1yzqKG7tW7xAC94iiNPLxtuzzej7AW8hVxJ2d5ytSn8h1lidR3VD1E088ws5yc

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 51QukPicVHtEWVsqalvXuurnQIdyidS9RbrV2SsYWv8xcB88YQtXsoMo2FyXU3o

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
-- Name: fn_sl_auditoriadatos(date); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_auditoriadatos(p_fechafiltro date DEFAULT NULL::date) RETURNS TABLE(ausuario character varying, afechaacceso timestamp without time zone, afechacierre timestamp without time zone, aaccion character varying, atablaafectada character varying, aidregistro integer, afechahoraaccion timestamp without time zone, adatosnuevos jsonb, adatosantiguos jsonb)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select GU.usuario, AA.fechaacceso, AA.fechacierre, AD.accion, AD.tablaafectada, AD.idregistro, AD.fechahora, AD.datosnuevos, AD.datosantiguos
		from seguridad.tbauditoriadatos AD
		left join seguridad.tbauditoriaacceso AA on AA.idauditoriaacceso = AD.idauditoriaacceso
		inner join seguridad.tbusuariosgestionusuarios UGU on UGU.idusuario = AD.idusuario
		inner join seguridad.tbgestionusuarios GU on GU.idgusuario = UGU.idgusuario
		where AD.fechahora::date = coalesce(p_fechafiltro::date,AD.fechahora::date)
		order by AD.fechahora desc;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_auditoriadatos(p_fechafiltro date) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 51QukPicVHtEWVsqalvXuurnQIdyidS9RbrV2SsYWv8xcB88YQtXsoMo2FyXU3o

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict fEoNVzLiLBU8cHeys3vWZ0WjNKHBfQ66jfclWYCwnuPuMlCxGtAHh0FuxaFC0kU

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
-- Name: fn_sl_datos_tablas_maestras(text, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text) RETURNS TABLE(mid integer, mnombre text, mestado text)
    LANGUAGE plpgsql
    AS $$
declare 
	v_oid oid;
    v_col_id text;
    v_col_nombre text;
begin
	v_oid := p_esquematabla::regclass::oid;

    select a.attname into v_col_id
    from pg_index i
    join pg_attribute a on a.attrelid = i.indrelid and a.attnum = any(i.indkey)
    where i.indrelid = v_oid and i.indisprimary;

	select a.attname into v_col_nombre
    from pg_attribute a
    join pg_type t on a.atttypid = t.oid
    where a.attrelid = v_oid
      and a.attnum > 0 
      and not a.attisdropped
      and t.typname in ('varchar', 'text')
    order by a.attnum
    limit 1;
	
	return query 
    execute format('
        select 
            %I::integer, 
            %I::text, 
            case when estado = true then ''activo'' else ''inactivo'' end 
        from %s 
        where %I::text ilike %L
    ', 
    v_col_id,
    v_col_nombre,
    p_esquematabla,
    lower(v_col_nombre),
    '%' || lower(p_filtro) || '%');
end
$$;


ALTER FUNCTION seguridad.fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fEoNVzLiLBU8cHeys3vWZ0WjNKHBfQ66jfclWYCwnuPuMlCxGtAHh0FuxaFC0kU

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

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 7Wzel8kuvSvRnO7aGKRFh8yJ02oMLtkOy5MRqaJ14ch6sVyyPp0tzz7J5zkTS4C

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
-- Name: fn_sl_logoinstitucion(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_logoinstitucion() RETURNS TABLE(iidinstitucion integer, inombreinstitucion text, iestado boolean, iurllogo text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select I.idinstitucion, I.nombreinstitucion, I.estado, public.pgp_sym_decrypt(public.dearmor(LI.urllogo), '0147852369')::text url
        from general.tbinstituciones I
                 left join seguridad.tblogoinstituciones LI on I.idinstitucion = LI.idinstitucion;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_logoinstitucion() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7Wzel8kuvSvRnO7aGKRFh8yJ02oMLtkOy5MRqaJ14ch6sVyyPp0tzz7J5zkTS4C

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict kuZe69mrICPncgxJZOBFlD4cZaszpMFDZGCfsguq9gFFNXUy8LoQTyCgPgODaM5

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
-- Name: fn_sl_privilegios_tablas_roles(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) RETURNS TABLE(pesquema name, ptabla name, pesquematabla text, pnombre text, pdescripcion text, ppselect boolean, ppinsert boolean, ppupdate boolean, ppdelete boolean)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select esquema,
               tabla,
               esquematabla,
               nombre,
               descripcion,
               pselect,
               pinsert,
               pupdate,
               pdelete
        from seguridad.vw_vw_privilegios_tablas_roles
        where rolmostrar = rol
          and rolservidor = concat('role_', lower(rol));
end
$$;


ALTER FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict kuZe69mrICPncgxJZOBFlD4cZaszpMFDZGCfsguq9gFFNXUy8LoQTyCgPgODaM5

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 34Qwax4uOk8AyApfWUWY9uQ2vcdav32vsC5ieaOTUi5gl1trgQk2BVFtBJ4JMZO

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
-- Name: fn_sl_rolservidor_rolapp(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_rolservidor_rolapp() RETURNS TABLE(pidrol integer, prol character varying, pidgrol integer, pgrol character varying, pgdescripcion text, prelacion boolean)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select idrol, rol, idgrol, grol, descripcion, relacion
        from seguridad.vw_conexion_rol_grol
        where estadorolg = true;
end
$$;


ALTER FUNCTION seguridad.fn_sl_rolservidor_rolapp() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 34Qwax4uOk8AyApfWUWY9uQ2vcdav32vsC5ieaOTUi5gl1trgQk2BVFtBJ4JMZO

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict J7iPCrkP83v7TQ1Vx7d59rIadpqPX95Bsro1KflmA99dIPQWHyQeD7TrGcah2Mx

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
-- Name: fn_sl_tablas_maestras(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_tablas_maestras() RETURNS TABLE(pesquematabla text, pnombre text, pdescripcion text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select distinct esquematabla,
               nombre, descripcion
        from seguridad.vw_vw_privilegios_tablas_roles
		where tipo = 'maestra';
end
$$;


ALTER FUNCTION seguridad.fn_sl_tablas_maestras() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict J7iPCrkP83v7TQ1Vx7d59rIadpqPX95Bsro1KflmA99dIPQWHyQeD7TrGcah2Mx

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

-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Wi2Q17drUX4QMHWZUGNOTtpuWUwhIaHghSlqdYhu9AtvujVmdAhhCu3Hc3Sygvd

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
-- Name: fn_tg_auditoriadatos_tbconfiguracionescorreos(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_tg_auditoriadatos_tbconfiguracionescorreos() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.correoemisor    != OLD.correoemisor)    OR
           (NEW.estado          != OLD.estado)          OR
           (NEW.servidorsmtp    IS DISTINCT FROM OLD.servidorsmtp)    OR
           (NEW.puertosmtp      IS DISTINCT FROM OLD.puertosmtp)      OR
           (NEW.ssl             IS DISTINCT FROM OLD.ssl)             OR
           (NEW.nombreremitente IS DISTINCT FROM OLD.nombreremitente) OR
           (NEW.idusuario       IS DISTINCT FROM OLD.idusuario) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idconfiguracioncorreo,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    (to_jsonb(NEW) - 'idconfiguracioncorreo' - 'contrasenaaplicacion' - 'fechahoracreacion'),
                    (to_jsonb(OLD) - 'idconfiguracioncorreo' - 'contrasenaaplicacion' - 'fechahoracreacion'));
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idconfiguracioncorreo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                (to_jsonb(NEW) - 'idconfiguracioncorreo' - 'contrasenaaplicacion'- 'fechahoracreacion'), NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idconfiguracioncorreo,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, (to_jsonb(OLD) - 'idconfiguracioncorreo' - 'contrasenaaplicacion'- 'fechahoracreacion'));
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION seguridad.fn_tg_auditoriadatos_tbconfiguracionescorreos() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbgestionroles(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionroles() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.grol        != OLD.grol)       OR
           (NEW.descripcion != OLD.descripcion) OR
           (NEW.estado      != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idgrol,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idgrol' - 'rolservidor' - 'fechahoracreacion',
                    to_jsonb(OLD) - 'idgrol' - 'rolservidor' - 'fechahoracreacion');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idgrol,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idgrol' - 'rolservidor' - 'fechahoracreacion', NULL);
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idgrol,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idgrol' - 'rolservidor' - 'fechahoracreacion');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionroles() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbgestionrolesroles(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionrolesroles() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.estado    != OLD.estado) OR
           (NEW.idrol     IS DISTINCT FROM OLD.idrol)     OR
           (NEW.idgrol IS DISTINCT FROM OLD.idgrol) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idgrolrol,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    to_jsonb(NEW) - 'idgrolrol',
                    to_jsonb(OLD) - 'idgrolrol');
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'INSERT') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, NEW.idgrolrol,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                to_jsonb(NEW) - 'idgrolrol', NULL);
        RETURN NEW;
    END IF;

    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idgrolrol,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, to_jsonb(OLD) - 'idgrolrol');
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionrolesroles() OWNER TO sgra_backup;

--
-- Name: fn_tg_auditoriadatos_tbgestionusuarios(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionusuarios() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idauditacceso INTEGER;
    v_idusuario     INTEGER;
    v_accion        TEXT;
BEGIN
    v_idauditacceso := nullif(current_setting('mi_app.idauditacceso', true), '')::int;
    select seguridad.fn_vlinteger_usuarioidusuario(session_user) into v_idusuario;
    v_accion := TG_OP;
 
    IF (v_accion = 'UPDATE') THEN
        IF (NEW.usuario != OLD.usuario) OR
           (NEW.estado  != OLD.estado) THEN
            INSERT INTO seguridad.tbauditoriadatos
                (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
            VALUES (v_idusuario, v_idauditacceso, NEW.idgusuario,
                    concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                    (to_jsonb(NEW) - 'idgusuario' - 'contrasena' - 'fechahoracreacion'),
                    (to_jsonb(OLD) - 'idgusuario' - 'contrasena' - 'fechahoracreacion'));
        END IF;
        RETURN NEW;
    END IF;
 
    IF (v_accion = 'DELETE') THEN
        INSERT INTO seguridad.tbauditoriadatos
            (idusuario, idauditoriaacceso, idregistro, tablaafectada, accion, datosnuevos, datosantiguos)
        VALUES (v_idusuario, v_idauditacceso, OLD.idgusuario,
                concat(TG_TABLE_SCHEMA, '.', TG_TABLE_NAME), v_accion,
                NULL, (to_jsonb(OLD) - 'idgusuario' - 'contrasena' - 'fechahoracreacion'));
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionusuarios() OWNER TO sgra_backup;

--
-- Name: fn_vlinteger_usuarioidusuario(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
	v_idusuario integer;
begin
        select UGU.idusuario into v_idusuario from seguridad.tbgestionusuarios GU
		inner join seguridad.tbusuariosgestionusuarios UGU on GU.idgusuario = UGU.idgusuario
		where GU.usuario = substring(p_usuario::text from 3);

		return v_idusuario;
end;
$$;


ALTER FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Wi2Q17drUX4QMHWZUGNOTtpuWUwhIaHghSlqdYhu9AtvujVmdAhhCu3Hc3Sygvd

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

