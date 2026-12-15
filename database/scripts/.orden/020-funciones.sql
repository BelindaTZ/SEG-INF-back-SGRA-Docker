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

