-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict rigZnTKL7TxTwEi8RsGq5g4bENVR8g1lPUS278kzq2hIvROsQPWqkG8YSSGsGJb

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
-- Name: sp_in_credenciales_nuevo_usuario(integer, integer); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $_$
DECLARE
    v_nombres       character varying(100);
    v_apellidos     character varying(100);
    v_identificador character varying(13);
    v_correo        character varying(200);
    v_ya_tiene_acceso integer;
    v_idrol_efectivo  integer;
    v_contrasena_hash text;
BEGIN

    -- 1. Verificar que el usuario existe
    SELECT nombres, apellidos, identificador, correo
    INTO v_nombres, v_apellidos, v_identificador, v_correo
    FROM general.tbusuarios
    WHERE idusuario = p_idusuario;

    IF NOT FOUND THEN
        p_mensaje := 'Error: No existe un usuario con idusuario = ' || p_idusuario || '.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 2. Verificar que no tenga ya credenciales activas
    SELECT count(*) INTO v_ya_tiene_acceso
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario;

    IF v_ya_tiene_acceso > 0 THEN
        -- Retornar el username existente sin error, por idempotencia
        SELECT nombreusuario INTO p_nombreusuario
        FROM seguridad.tbaccesos
        WHERE idusuario = p_idusuario
        LIMIT 1;

        p_mensaje := 'Aviso: El usuario ya tiene credenciales registradas. Username: ' || p_nombreusuario;
        p_exito   := true;
        RETURN;
    END IF;

    -- 3. Determinar idrol efectivo
    IF p_idrol IS NOT NULL THEN
        v_idrol_efectivo := p_idrol;
    ELSE
        SELECT idrol INTO v_idrol_efectivo
        FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND estado = true
        LIMIT 1;
    END IF;

    IF v_idrol_efectivo IS NULL THEN
        p_mensaje := 'Error: No se especificó rol y el usuario no tiene rol asignado en tbusuariosroles.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 4. Asignar rol en tbusuariosroles si no existe
    IF NOT EXISTS (
        SELECT 1 FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND idrol = v_idrol_efectivo
    ) THEN
        INSERT INTO seguridad.tbusuariosroles (estado, idrol, idusuario)
        VALUES (true, v_idrol_efectivo, p_idusuario);
    END IF;

    -- 5. Generar nombre de usuario único
    p_nombreusuario := seguridad.fn_generar_nombreusuario(v_nombres::text, v_apellidos::text);

    -- 6. Hashear cédula con bcrypt (contraseña temporal)
    --    pgcrypto gen_salt('bf', 12) → $2a$12$... compatible con Node.js bcrypt.compare()
    v_contrasena_hash := public.crypt(v_identificador, public.gen_salt('bf', 12));

    -- 7. Insertar credenciales en tbaccesos con estado 'C' (Cambiar contraseña)
    INSERT INTO seguridad.tbaccesos (contrasena, estado, nombreusuario, idusuario)
    VALUES (v_contrasena_hash, 'C', p_nombreusuario, p_idusuario);

    p_mensaje := 'Credenciales creadas exitosamente. Usuario: ' || p_nombreusuario
              || ' | Contraseña temporal: cédula del usuario (' || v_identificador || ')'
              || ' | Correo destino: ' || v_correo;
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado al crear credenciales: ' || SQLERRM;
    p_exito   := false;
END;
$_$;


ALTER PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict rigZnTKL7TxTwEi8RsGq5g4bENVR8g1lPUS278kzq2hIvROsQPWqkG8YSSGsGJb

