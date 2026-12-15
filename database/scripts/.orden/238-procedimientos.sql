-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict tMOpjtdmVS9wOgHLHu6BMjYHzWKgYr4h4mcwbWC649CEXyJsmBKdaiJvezcTPVQ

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
-- Name: sp_up_primer_cambio_contrasena(integer, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idaccesso      integer;
    v_nombreusuario  character varying(50);
    v_estado_actual  character(1);
    v_idrol          integer;
    v_idgroles_csv   text;
    v_contrasena_hash text;
    v_msg_sp         text;
    v_exito_sp       boolean;
    v_idgusuario     integer;
BEGIN

    -- 1. Validar contraseña no vacía
    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 2. Obtener el registro de acceso y verificar estado
    SELECT idaccesso, nombreusuario, estado
    INTO v_idaccesso, v_nombreusuario, v_estado_actual
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas en el sistema.';
        p_exito   := false;
        RETURN;
    END IF;

    IF v_estado_actual <> 'C' THEN
        p_mensaje := 'Error: Este usuario no está en estado "Cambiar contraseña". Estado actual: ' || v_estado_actual;
        p_exito   := false;
        RETURN;
    END IF;

    -- 3. Obtener el idrol APP del usuario
    SELECT idrol INTO v_idrol
    FROM seguridad.tbusuariosroles
    WHERE idusuario = p_idusuario AND estado = true
    LIMIT 1;

    IF v_idrol IS NULL THEN
        p_mensaje := 'Error: El usuario no tiene rol asignado. Contacte al administrador.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 4. Obtener los idgrol del SERVIDOR correspondientes al rol APP del usuario
    --    Mapeo: tbroles.idrol → tbgestionrolesroles → tbgestionroles.idgrol
    --    (puede ser más de uno, p.ej. Administrador tiene idgrol 4 y 6)
    SELECT string_agg(grr.idgrol::text, ',')
    INTO v_idgroles_csv
    FROM seguridad.tbgestionrolesroles grr
    WHERE grr.idrol = v_idrol
      AND grr.estado = true;

    IF v_idgroles_csv IS NULL THEN
        p_mensaje := 'Error: No hay roles de servidor configurados para este rol de usuario. '
                  || 'Contacte al administrador del sistema.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 5. Hashear la nueva contraseña para tbaccesos (bcrypt via pgcrypto)
    v_contrasena_hash := public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12));

    -- 6a. Actualizar tbaccesos: nueva contraseña y estado 'A' (Activo)
    UPDATE seguridad.tbaccesos
    SET contrasena = v_contrasena_hash,
        estado     = 'A'
    WHERE idaccesso = v_idaccesso;

    -- 6b. Crear el usuario a nivel PostgreSQL SERVER
    --     sp_in_creargusuario recibe:
    --       p_gusuario    → nombreusuario (sin el prefijo 'l_', el SP lo agrega internamente)
    --       p_gcontrasena → contraseña en TEXTO PLANO (el SP la encripta con PGP y hace CREATE USER)
    --       p_roles       → CSV de idgrol del servidor
    CALL seguridad.sp_in_creargusuario(
        v_nombreusuario::character varying,
        p_nueva_contrasena,
        v_idgroles_csv,
        v_msg_sp,
        v_exito_sp
    );

    IF NOT v_exito_sp THEN
        -- Revertir el UPDATE de tbaccesos ante fallo del SERVER
        UPDATE seguridad.tbaccesos
        SET contrasena = (
            SELECT contrasena FROM seguridad.tbaccesos WHERE idaccesso = v_idaccesso
        ),
        estado = 'C'
        WHERE idaccesso = v_idaccesso;

        p_mensaje := 'Error al crear usuario en el servidor: ' || v_msg_sp
                  || ' | Los cambios en tbaccesos fueron revertidos.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 7. Obtener el idgusuario recién creado en tbgestionusuarios
    SELECT idgusuario INTO v_idgusuario
    FROM seguridad.tbgestionusuarios
    WHERE upper(usuario) = upper(v_nombreusuario)
    LIMIT 1;

    IF v_idgusuario IS NULL THEN
        p_mensaje := 'Advertencia: Usuario servidor creado pero no se pudo recuperar su idgusuario '
                  || 'para el vínculo en tbusuariosgestionusuarios.';
        p_exito   := true; -- El usuario SÍ fue creado, es una advertencia menor
        RETURN;
    END IF;

    -- 8. Vincular usuario APP con usuario SERVIDOR en la tabla puente
    INSERT INTO seguridad.tbusuariosgestionusuarios (estado, idusuario, idgusuario)
    VALUES (true, p_idusuario, v_idgusuario);

    p_mensaje := 'Contraseña actualizada y usuario de servidor creado exitosamente. '
              || 'Login PostgreSQL habilitado como: l_' || v_nombreusuario;
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado en el proceso de cambio de contraseña: ' || SQLERRM;
    p_exito   := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict tMOpjtdmVS9wOgHLHu6BMjYHzWKgYr4h4mcwbWC649CEXyJsmBKdaiJvezcTPVQ

