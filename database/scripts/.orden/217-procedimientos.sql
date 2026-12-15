-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 7hjgguZZuOkefVWWjd0l4fMnOZfzA5MupQlzVGs1rDZueayxadC3x8AEIRMBnUi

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
-- Name: sp_in_creargusuario(character varying, text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_nuevo_idgusuario integer;
	v_roles_servidor text;
	v_gusuario_normalizado text;
begin

    select count(*) into v_existencia from seguridad.tbgestionusuarios where upper(usuario) = upper(trim(p_gusuario));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un usuario con el nombre ingresado.';
        p_exito := false;
        return;
    end if;
	
	if p_roles is null or trim(p_roles) = '' then
		p_mensaje := 'Se tiene que asignar minimo un rol al usuario';
        p_exito := false;
		return;
	end if;

	v_gusuario_normalizado := seguridad.fn_normalizar_texto(p_gusuario);

    execute format('Create user %I with password %L login', concat('l_', trim(v_gusuario_normalizado)), trim(p_gcontrasena));

    insert into seguridad.tbgestionusuarios(usuario, contrasena, estado)
    values (
        trim(v_gusuario_normalizado), 
        public.armor(public.pgp_sym_encrypt(trim(p_gcontrasena)::text, '0147852369'::text)), 
        true
    ) returning idgusuario into v_nuevo_idgusuario;

    insert into seguridad.tbgestionusuariosroles (idgusuario, idgrol)
    select v_nuevo_idgusuario, unnest(string_to_array(p_roles, ',')::integer[]);

	select string_agg(quote_ident(rolservidor),',') into v_roles_servidor 
		from seguridad.tbgestionroles where idgrol = any (
		string_to_array(p_roles, ',')::integer[]
	);

	execute format('Grant %s to %I',v_roles_servidor ,concat('l_', trim(v_gusuario_normalizado)));

    p_mensaje := 'Usuario creado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error al crear el usuario servidor: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7hjgguZZuOkefVWWjd0l4fMnOZfzA5MupQlzVGs1rDZueayxadC3x8AEIRMBnUi

