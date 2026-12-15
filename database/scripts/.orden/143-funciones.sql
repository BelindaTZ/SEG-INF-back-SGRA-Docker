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

