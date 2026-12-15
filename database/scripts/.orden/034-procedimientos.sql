-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict mg1PhotSr0m6dYtjcLJ7SybxH0GcLzqwHGhzJ9BV11nJe8mV4zXnDOetmg2eHjo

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
-- Name: sp_in_carga_estudiante(jsonb, integer); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idcarrera     integer;
    v_idrol_est     integer;
    v_contador      integer;
BEGIN
    p_exito := false;

    -- 1. Obtener la carrera del coordinador
    SELECT idcarrera INTO v_idcarrera
    FROM academico.tbcoordinaciones
    WHERE idusuario = p_idusuario_coordinador AND estado = true
    LIMIT 1;

    IF v_idcarrera IS NULL THEN
        p_mensaje := 'Error: El usuario coordinador no tiene una carrera activa asignada.';
        RETURN;
    END IF;

    -- 2. Obtener el ID del rol estudiante
    SELECT idrol INTO v_idrol_est 
    FROM seguridad.tbroles 
    WHERE upper(rol) LIKE '%ESTUDIANTE%' 
    LIMIT 1;

    IF v_idrol_est IS NULL THEN
        p_mensaje := 'Error: No se encontró el rol de estudiante en el sistema.';
        RETURN;
    END IF;

    -- 3. Crear tabla temporal con datos limpios
    CREATE TEMP TABLE tmp_estudiantes_carga ON COMMIT DROP AS
    SELECT 
        TRIM(identificacion) AS identificador,
        UPPER(TRIM(nombres)) AS nombres,
        UPPER(TRIM(COALESCE(apellidos, ''))) AS apellidos,
        LOWER(TRIM(correo)) AS correo,
        SUBSTRING(TRIM(split_part(COALESCE(telefono, ''), ',', 1)), 1, 10) AS telefono
    FROM jsonb_to_recordset(p_json_data) 
    AS x(identificacion text, nombres text, apellidos text, correo text, telefono text);

    -- CAPTURAR EL CONTADOR AQUÍ (Total de registros a procesar)
    SELECT count(*) INTO v_contador FROM tmp_estudiantes_carga;

    -- 4. UPSERT Masivo en general.tbusuarios
    INSERT INTO general.tbusuarios (identificador, nombres, apellidos, correo, telefono, idgenero, idinstitucion)
    SELECT 
        identificador, nombres, apellidos, 
        NULLIF(correo, ''), 
        COALESCE(NULLIF(telefono, ''), '0000000000'), 
        1, 1
    FROM tmp_estudiantes_carga
    ON CONFLICT (identificador) DO UPDATE SET
        nombres = EXCLUDED.nombres,
        apellidos = EXCLUDED.apellidos,
        correo = COALESCE(NULLIF(EXCLUDED.correo, ''), general.tbusuarios.correo),
        telefono = COALESCE(NULLIF(EXCLUDED.telefono, ''), general.tbusuarios.telefono);

    -- 5. Inserción masiva en academico.tbestudiantes
    INSERT INTO academico.tbestudiantes (estado, idcarrera, idusuario)
    SELECT true, v_idcarrera, u.idusuario
    FROM general.tbusuarios u
    JOIN tmp_estudiantes_carga t ON u.identificador = t.identificador
    WHERE NOT EXISTS (
        SELECT 1 FROM academico.tbestudiantes e WHERE e.idusuario = u.idusuario
    );

    -- 6. Asignación masiva de Roles
    INSERT INTO seguridad.tbusuariosroles (idusuario, idrol, estado)
    SELECT u.idusuario, v_idrol_est, true
    FROM general.tbusuarios u
    JOIN tmp_estudiantes_carga t ON u.identificador = t.identificador
    WHERE NOT EXISTS (
        SELECT 1 FROM seguridad.tbusuariosroles ur 
        WHERE ur.idusuario = u.idusuario AND ur.idrol = v_idrol_est
    );

    -- El contador ya tiene el valor del paso 3
    p_mensaje := 'Proceso completado. Registros procesados: ' || v_contador;
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error en carga masiva: ' || SQLERRM;
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict mg1PhotSr0m6dYtjcLJ7SybxH0GcLzqwHGhzJ9BV11nJe8mV4zXnDOetmg2eHjo

