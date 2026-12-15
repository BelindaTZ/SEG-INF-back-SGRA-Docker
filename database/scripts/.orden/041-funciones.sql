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

