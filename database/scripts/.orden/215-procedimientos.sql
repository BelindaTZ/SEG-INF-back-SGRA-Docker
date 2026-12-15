-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 5N9bkTcsn62YuuGH5s480DqrFtqXvGFVujb8zhp0MuS9bKa6wklwP9m0XbG8IVd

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
-- Name: sp_in_creargrol(character varying, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_rolservidor text;
begin

    select count(*) into v_existencia 
	from seguridad.tbgestionroles 
	where upper(grol) = upper(trim(p_grol));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un rol con el nombre ingresado.';
        p_exito := false;
        return;
    end if;

	v_rolservidor := concat('role_',lower(trim(p_grol)));

    execute format('create role %I with nologin', trim(v_rolservidor));

    insert into seguridad.tbgestionroles (grol,rolservidor, descripcion, estado, fechahoracreacion)
	values (trim(p_grol), v_rolservidor, trim(p_descripcion), true, CURRENT_TIMESTAMP);

    p_mensaje := 'Rol creado exitosamente';
    p_exito := true;

    --commit;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear el rol: ', SQLERRM);
        p_exito := false;
        --rollback;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 5N9bkTcsn62YuuGH5s480DqrFtqXvGFVujb8zhp0MuS9bKa6wklwP9m0XbG8IVd

