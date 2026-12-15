-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 3Z1So6YL4VmrY5nOhAvUan3dB3g6DrRYapzVTc60V69xTpN0bUtQIaxi3rvFayx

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
-- Name: sp_up_grol(integer, character varying, text, boolean); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_existencia_idgrol integer;
    v_rol_antiguo character varying;
    v_rolservidor_antiguo text;
    v_rolservidor_nuevo text;
begin
	select count(*) into v_existencia_idgrol
	from seguridad.tbgestionroles 
	where idgrol = p_idgrol;

	if v_existencia_idgrol = 0 then
        p_mensaje := 'El rol a modificar no existe';
        p_exito := false;
        return;
    end if;

    select count(*) into v_existencia 
    from seguridad.tbgestionroles 
    where upper(grol) = upper(trim(p_grol))
      and idgrol != p_idgrol;

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe otro rol con el nombre ingresado';
        p_exito := false;
        return;
    end if;

	select grol, rolservidor INTO v_rol_antiguo, v_rolservidor_antiguo
    from seguridad.tbgestionroles 
    where idgrol = p_idgrol;

    v_rolservidor_nuevo := concat('role_', lower(trim(p_grol)));

    if upper(v_rol_antiguo) != upper(trim(p_grol)) then
        execute format('alter role %I rename to %I', 
                       trim(v_rolservidor_antiguo), 
                       trim(v_rolservidor_nuevo));
    end if;

    update seguridad.tbgestionroles
    set grol = trim(p_grol),
        rolservidor = v_rolservidor_nuevo,
        descripcion = trim(p_descripcion),
		estado = p_estado
    where idgrol = p_idgrol;

    p_mensaje := 'Rol modificado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al modificar el rol: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 3Z1So6YL4VmrY5nOhAvUan3dB3g6DrRYapzVTc60V69xTpN0bUtQIaxi3rvFayx

