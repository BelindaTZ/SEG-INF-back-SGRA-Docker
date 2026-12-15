-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Lt8FY58SaSohlFUfK1kfp0W6CORjvXXjghUE8QnjQ6fvF7JsAhsDqHPkjh2CSzn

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
-- Name: sp_in_auditoriaacceso(integer, character varying, text, character varying, character varying, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_auditoriaacceso(IN p_idusuario integer, IN p_direccionip character varying, IN p_navegador text, IN p_accion character varying, IN p_so character varying, IN p_session character varying, OUT p_idauditoriaacceso integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
begin

	p_direccionip := split_part(inet_client_addr()::text,'/',1);

    insert into seguridad.tbauditoriaacceso (idusuario, direccionip, navegador, fechaacceso, accion, sesion, so)
    values (p_idusuario, p_direccionip, p_navegador, current_timestamp, p_accion,
            public.armor(public.pgp_sym_encrypt(trim(p_session)::text, '0147852369'::text)), p_so)
    returning idauditoriaacceso into p_idauditoriaacceso;

exception
    when others then
        p_idauditoriaacceso := 0;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_auditoriaacceso(IN p_idusuario integer, IN p_direccionip character varying, IN p_navegador text, IN p_accion character varying, IN p_so character varying, IN p_session character varying, OUT p_idauditoriaacceso integer) OWNER TO sgra_backup;

--
-- Name: sp_in_configuracioncorreo(integer, text, text, character varying, integer, boolean, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_existencia integer;
begin

    select count(*) into v_existencia 
    from seguridad.tbconfiguracionescorreos 
    where upper(trim(correoemisor)) = upper(trim(p_correo));

    if (v_existencia > 0) then
        p_mensaje := 'El correo ingresado ya se encuentra registrado.';
        p_exito := false;
        return;
    end if;

    update seguridad.tbconfiguracionescorreos
    set estado = false
    where estado = true;

    insert into seguridad.tbconfiguracionescorreos (
        idusuario, 
        correoemisor, 
        contrasenaaplicacion, 
		servidorsmtp,
		puertosmtp,
		ssl,
		nombreremitente,
        estado, 
        fechahoracreacion
    )
    values (
        p_idusuario, 
        trim(p_correo), 
        public.armor(public.pgp_sym_encrypt(trim(p_contrasena)::text, '0147852369'::text)), 
		p_servidorsmtp,
		p_puertosmtp,
		p_ssl,
		p_nombreremitente,
        true, 
        CURRENT_TIMESTAMP
    );

    p_mensaje := 'Configuración de correo creada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear la configuración de correo: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Lt8FY58SaSohlFUfK1kfp0W6CORjvXXjghUE8QnjQ6fvF7JsAhsDqHPkjh2CSzn

