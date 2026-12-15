-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gzpyYiBIUHJnTiizbwxeic0aWOrW599WQHr6xpOmVdO0EQy6kFaZ3XdCZxubUFj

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
-- Name: sp_up_configuracioncorreo(integer, integer, text, text, character varying, integer, boolean, character varying, boolean); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_existenciacorreo integer;
	v_existenciaidcorreo integer;
begin

	select count(*) into v_existenciaidcorreo
	from seguridad.tbconfiguracionescorreos
	where idconfiguracioncorreo = p_idconfiguracioncorreo;

	if (v_existenciaidcorreo = 0) then
        p_mensaje := 'El id del correo del correo seleccionado no existe.';
        p_exito := false;
        return;
    end if;

    select count(*) into v_existenciacorreo 
    from seguridad.tbconfiguracionescorreos 
    where upper(trim(correoemisor)) = upper(trim(p_correo)) 
	and idconfiguracioncorreo != p_idconfiguracioncorreo;

    if (v_existenciacorreo > 0) then
        p_mensaje := 'El correo ingresado ya se encuentra registrado.';
        p_exito := false;
        return;
    end if;

	if (p_estado) then
	    update seguridad.tbconfiguracionescorreos
	    set estado = false;
	end if;

	update seguridad.tbconfiguracionescorreos 
	set idusuario = p_idusuario,
	correoemisor = trim(p_correo),
	contrasenaaplicacion = public.armor(public.pgp_sym_encrypt(trim(p_contrasena), '0147852369'))::text, 
	servidorsmtp = p_servidorsmtp,
	puertosmtp = p_puertosmtp,
	ssl = p_ssl,
	nombreremitente = p_nombreremitente,
    estado = p_estado
	where idconfiguracioncorreo = p_idconfiguracioncorreo;

    p_mensaje := 'Configuración de correo actualizada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar la configuración del correo: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gzpyYiBIUHJnTiizbwxeic0aWOrW599WQHr6xpOmVdO0EQy6kFaZ3XdCZxubUFj

