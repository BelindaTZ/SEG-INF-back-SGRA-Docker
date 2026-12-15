-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hgMHL3PgsLusrUteDzp5Z0nm12e6KpyR4xoU2UOLimVoHX1l5ZdDcQLQNBQzBoC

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
-- Name: sp_in_tablas_maestras(text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_tablas_maestras(IN p_esquematabla text, IN p_valor text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_oid oid;
    v_col_nombre text;
	v_existe integer;
begin
    v_oid := p_esquematabla::regclass::oid;

    select a.attname into v_col_nombre
    from pg_attribute a
    join pg_type t on a.atttypid = t.oid
    where a.attrelid = v_oid
      and a.attnum > 0 
      and not a.attisdropped
      and t.typname in ('varchar', 'text')
    order by a.attnum
    limit 1;

    if v_col_nombre is null then
        p_mensaje := 'No se encontró una columna de texto en la tabla para insertar el valor.';
        p_exito := false;
        return;
    end if;

	execute format('select count(*) from %s where lower(%I) = lower(trim(%L))', p_esquematabla, v_col_nombre, p_valor) INTO v_existe;

	if v_existe > 0 then
		p_mensaje := concat('El dato ',p_valor,' ya existe');
        p_exito := false;
        return;
    end if;

    execute format('insert into %s (%I, estado) values (%L, true)', 
                    p_esquematabla, 
                    v_col_nombre, 
                    trim(p_valor));
					
    p_mensaje := 'Registro insertado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al insertar en tabla maestra: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_tablas_maestras(IN p_esquematabla text, IN p_valor text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_in_up_asignacionroles(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_up_asignacionroles(IN p_json_asignaciones text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_json jsonb;
Begin
    v_json := p_json_asignaciones::jsonb;

	update seguridad.tbgestionrolesroles
    set estado = false
    where idrol in (
        select (item ->> 'roleAppGId')::integer
        from jsonb_array_elements(v_json) as item
    );

    update seguridad.tbgestionrolesroles grr
    set estado = true
    from (select (item ->> 'roleAppGId')::integer                            idrol,
                 jsonb_array_elements_text(item -> 'serverRoleIds')::integer idgrol
          from jsonb_array_elements(v_json) as item) tj
    where grr.idrol = tj.idrol
      and grr.idgrol = tj.idgrol;

    insert into seguridad.tbgestionrolesroles(idrol, idgrol, estado)
    select tj.idrol, tj.idgrol, true
    from (select (item ->> 'roleAppGId')::integer                            idrol,
                 jsonb_array_elements_text(item -> 'serverRoleIds')::integer idgrol
          from jsonb_array_elements(v_json) as item) tj
    where not EXISTS (select 1
                      from seguridad.tbgestionrolesroles grr
                      where grr.idrol = tj.idrol
                        and grr.idgrol = tj.idgrol);

    p_mensaje := 'Asignación de roles actualizada correctamente';
    p_exito := true;

Exception
    when others then
        p_mensaje := concat('Error al actualizar la asignación de roles: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_up_asignacionroles(IN p_json_asignaciones text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_in_up_roles_permisos(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_up_roles_permisos(IN p_permisos text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
	v_idgrol integer;
    v_rolservidor character varying;
	v_longitud integer;
	i integer;
	v_permisos_json jsonb;
	v_jsonarray jsonb;
	v_esquematabla text;
	v_permisoselect boolean;
	v_permisoinsert boolean;
	v_permisoupdate boolean;
	v_permisodelete boolean;
begin

	v_permisos_json	= p_permisos::jsonb;
	
	v_idgrol := (v_permisos_json ->> 'roleId')::integer;
	
	select rolservidor into v_rolservidor from seguridad.tbgestionroles where idgrol = v_idgrol;

	if v_rolservidor is null then
		p_mensaje := 'El rol seleccionado no existe';
		p_exito := false;
		return;
	end if;

	v_permisos_json := v_permisos_json -> 'permissions';
	
	v_longitud := jsonb_array_length(v_permisos_json);

	for i in 0..(v_longitud-1) loop
		v_jsonarray := v_permisos_json -> i;

		v_esquematabla := v_jsonarray ->> 'pesquematabla';
		v_permisoselect := (v_jsonarray ->> 'ppselect')::boolean;
		v_permisoinsert := (v_jsonarray ->> 'ppinsert')::boolean;
		v_permisoupdate := (v_jsonarray ->> 'ppupdate')::boolean;
		v_permisodelete := (v_jsonarray ->> 'ppdelete')::boolean;

		if v_permisoselect then
			execute format('grant select on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke select on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisoinsert then
			execute format('grant insert on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke insert on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisoupdate then
			execute format('grant update on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke update on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisodelete then
			execute format('grant delete on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke delete on table %s from %I', v_esquematabla, v_rolservidor);
		end if;
	end loop;

	p_mensaje := 'Permisos actualizados correctamente';
	p_exito := true;
	
exception
	when others then
		p_mensaje := concat('Error al actualizar los permisos: ', sqlerrm);
		p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_up_roles_permisos(IN p_permisos text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_up_auditoriaacceso(integer, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare 
	v_idextistente integer;
begin

	select count(*) into v_idextistente from seguridad.tbauditoriaacceso
	where idauditoriaacceso = p_idauditoriaacceso;

	if v_idextistente = 0 then
		return;
	end if;

	update seguridad.tbauditoriaacceso
	set fechacierre = current_timestamp,
	accion = p_accion
	where idauditoriaacceso = p_idauditoriaacceso;

exception
    when others then
		raise warning 'Error al intentar registrar auditoría de cierre de sesion: %', sqlerrm;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict hgMHL3PgsLusrUteDzp5Z0nm12e6KpyR4xoU2UOLimVoHX1l5ZdDcQLQNBQzBoC

