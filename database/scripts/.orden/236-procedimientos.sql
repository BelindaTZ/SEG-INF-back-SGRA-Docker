-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Me4xGTsR6yuJVx8JJTGdeJiEVrW7KZO4wQVLhxp1zbz3WTSjpet8nOp5BUv6nvt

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
-- Name: sp_up_logoinstitucion(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
	v_idinstitucion integer;
	v_urllogo text;
	v_estado boolean;
    v_existencia integer;
	v_json jsonb;
begin

	v_json := p_jsondatos::jsonb;
	v_idinstitucion := v_json ->> 'lidinstitucion';
	v_urllogo := v_json ->> 'lurllogo';
	v_estado := v_json ->> 'lestado';

    select count(*) into v_existencia 
    from general.tbinstituciones
    where idinstitucion = v_idinstitucion;

    if (v_existencia = 0) then
        p_mensaje := 'La institucion seleccionada no existe';
        p_exito := false;
        return;
    end if;

    update seguridad.tblogoinstituciones 
	set urllogo = public.armor(public.pgp_sym_encrypt(trim(v_urllogo), '0147852369'))::text,
	estado = true
	where idinstitucion = v_idinstitucion;

    p_mensaje := 'Logo actualizado para la institución guardado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar el logo para la institucion: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Me4xGTsR6yuJVx8JJTGdeJiEVrW7KZO4wQVLhxp1zbz3WTSjpet8nOp5BUv6nvt

