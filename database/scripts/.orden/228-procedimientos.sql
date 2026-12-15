-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WTvQFSHPG2DPMNsYEHqgQGhjpDNb61hZ3xwGoQ90lj6JlXdHXh8XkI3z46yjzCQ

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
-- Name: sp_up_cambiar_contrasena(integer, text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $_$
DECLARE
    v_idaccesso        integer;
    v_contrasena_bd    text;
    v_hash_normalizado text;
BEGIN

    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    SELECT idaccesso, contrasena
    INTO v_idaccesso, v_contrasena_bd
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas.';
        p_exito   := false;
        RETURN;
    END IF;

    -- Normalizar prefijo $2b$ → $2a$ para compatibilidad con pgcrypto
    v_hash_normalizado := replace(v_contrasena_bd, '$2b$', '$2a$');

    -- Verificar que la contraseña actual sea correcta
    IF public.crypt(p_contrasena_actual, v_hash_normalizado) <> v_hash_normalizado THEN
        p_mensaje := 'Error: La contraseña actual es incorrecta.';
        p_exito   := false;
        RETURN;
    END IF;

    -- Verificar que la nueva no sea igual a la actual
    IF public.crypt(p_nueva_contrasena, v_hash_normalizado) = v_hash_normalizado THEN
        p_mensaje := 'Error: La nueva contraseña no puede ser igual a la actual.';
        p_exito   := false;
        RETURN;
    END IF;

    UPDATE seguridad.tbaccesos
    SET contrasena = public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12))
    WHERE idaccesso = v_idaccesso;

    p_mensaje := 'Contraseña actualizada exitosamente.';
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado: ' || SQLERRM;
    p_exito   := false;
END;
$_$;


ALTER PROCEDURE seguridad.sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WTvQFSHPG2DPMNsYEHqgQGhjpDNb61hZ3xwGoQ90lj6JlXdHXh8XkI3z46yjzCQ

