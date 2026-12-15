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

