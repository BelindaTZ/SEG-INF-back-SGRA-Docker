-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict zkKrfVPro2dUFjEVRI4LA9Y6WhVpgZfxtnMgBgzyoZUjJKikYcLkS6kiaIFCCLX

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
-- Name: sp_up_gusuario(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_json jsonb;
    v_idgusuario integer;
    v_gusuario character varying;
    v_gcontrasena text;
    v_estado boolean;
    v_roles jsonb;
    v_existencia_idgusuario integer;
    v_existencia integer;
    v_usuario_antiguo character varying;
    v_roles_antiguos text;
    v_roles_servidor text;
BEGIN
    v_json := p_json_usuario::jsonb;
    
    v_idgusuario := (v_json ->> 'userGId')::integer;
    v_gusuario := trim(v_json ->> 'user');
    v_gcontrasena := trim(v_json ->> 'password');
    v_estado := (v_json ->> 'state')::boolean;
    v_roles := v_json -> 'roles';

    SELECT count(*) INTO v_existencia_idgusuario FROM seguridad.tbgestionusuarios WHERE idgusuario = v_idgusuario;
    IF v_existencia_idgusuario < 1 THEN
        p_mensaje := 'El usuario a modificar no existe';
        p_exito := false;
        RETURN;
    END IF;

    SELECT count(*) INTO v_existencia FROM seguridad.tbgestionusuarios WHERE upper(usuario) = upper(v_gusuario) AND idgusuario != v_idgusuario;
    IF v_existencia > 0 THEN
        p_mensaje := 'Ya existe otro usuario con el nombre ingresado';
        p_exito := false;
        RETURN;
    END IF;

    IF v_roles IS NULL OR jsonb_array_length(v_roles) = 0 THEN
        p_mensaje := 'Se tiene que asignar mínimo un rol al usuario';
        p_exito := false;
        RETURN;
    END IF;

    SELECT usuario INTO v_usuario_antiguo FROM seguridad.tbgestionusuarios WHERE idgusuario = v_idgusuario;

    IF upper(v_usuario_antiguo) != upper(v_gusuario) THEN
        EXECUTE format('ALTER USER %I RENAME TO %I', concat('l_', trim(v_usuario_antiguo)), concat('l_', v_gusuario));
    END IF;

    IF v_gcontrasena IS NOT NULL AND v_gcontrasena != '' THEN
        EXECUTE format('ALTER USER %I WITH PASSWORD %L', concat('l_', v_gusuario), v_gcontrasena);
    END IF;

    SELECT string_agg(quote_ident(r.rolservidor), ',') INTO v_roles_antiguos
    FROM seguridad.tbgestionroles r
    INNER JOIN seguridad.tbgestionusuariosroles ur ON r.idgrol = ur.idgrol
    WHERE ur.idgusuario = v_idgusuario;

    IF v_roles_antiguos IS NOT NULL THEN
        EXECUTE format('REVOKE %s FROM %I', v_roles_antiguos, concat('l_', v_gusuario));
    END IF;

    UPDATE seguridad.tbgestionusuarios
    SET usuario = v_gusuario,
        estado = v_estado,
        contrasena = CASE 
                        WHEN v_gcontrasena IS NOT NULL AND v_gcontrasena != '' 
                        THEN public.armor(public.pgp_sym_encrypt(v_gcontrasena::text, '0147852369'::text))
                        ELSE contrasena 
                     END
    WHERE idgusuario = v_idgusuario;

    DELETE FROM seguridad.tbgestionusuariosroles WHERE idgusuario = v_idgusuario;

    INSERT INTO seguridad.tbgestionusuariosroles (idgusuario, idgrol)
    SELECT v_idgusuario, jsonb_array_elements_text(v_roles)::integer;

    SELECT string_agg(quote_ident(rolservidor), ',') INTO v_roles_servidor 
    FROM seguridad.tbgestionroles 
    WHERE idgrol IN (SELECT jsonb_array_elements_text(v_roles)::integer);

    IF v_roles_servidor IS NOT NULL THEN
        EXECUTE format('GRANT %s TO %I', v_roles_servidor, concat('l_', v_gusuario));
    END IF;

    p_mensaje := 'Usuario modificado exitosamente';
    p_exito := true;

EXCEPTION
    WHEN OTHERS THEN
        p_mensaje := concat('Error inesperado al modificar el usuario: ', sqlerrm);
        p_exito := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict zkKrfVPro2dUFjEVRI4LA9Y6WhVpgZfxtnMgBgzyoZUjJKikYcLkS6kiaIFCCLX

