-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict A2kcAN4qnMMU3viXkbma1SQ7CcFMQBe6sDaGaOajyKQREW9YGDHsuoLzvuDdb2c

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
-- Name: sp_in_carga_docente(jsonb, character varying, boolean); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    rec jsonb;

    -- DTO
    v_nombres     varchar;
    v_apellidos   varchar;
    v_asignatura  varchar;
    v_paralelo    varchar;
    v_correo      varchar;

    -- Negocio
    v_idusuario    integer;
    v_iddocente    integer;
    v_idasignatura integer;
    v_idparalelo   integer;
    v_idperiodo    integer;

    -- Auxiliares
    v_correo_final varchar;
    v_contador     integer := 0;

    -- Manejo de errores
    v_err_msg     text;
    v_err_context text;
BEGIN
    p_exito := false;

    ------------------------------------------------------------------
    -- 1. VALIDACIÓN GLOBAL: PERIODO ACTIVO
    ------------------------------------------------------------------
    v_idperiodo := academico.fn_sl_id_periodo_activo();

    IF v_idperiodo IS NULL THEN
        p_mensaje := 'Error: No existe un periodo académico activo.';
        RETURN;
    END IF;

    ------------------------------------------------------------------
    -- 2. PROCESAMIENTO JSON
    ------------------------------------------------------------------
    FOR rec IN SELECT * FROM jsonb_array_elements(p_json_data)
    LOOP
        ------------------------------------------------------------------
        -- 2.1 EXTRACCIÓN Y LIMPIEZA
        ------------------------------------------------------------------
        v_nombres    := upper(trim(rec->>'nombres'));
        v_apellidos  := upper(trim(coalesce(rec->>'apellidos','')));
        v_asignatura := upper(trim(rec->>'asignaturaTexto'));
        v_paralelo   := upper(trim(rec->>'paraleloTexto'));
        v_correo     := lower(trim(rec->>'correo'));

        IF v_nombres IS NULL OR v_nombres = '' THEN
            RAISE EXCEPTION 'Nombre del docente requerido en fila %', v_contador + 1;
        END IF;

        ------------------------------------------------------------------
        -- 2.2 IDENTIFICACIÓN DEL USUARIO (MULTICRITERIO)
        ------------------------------------------------------------------
        -- Intentamos buscar por correo primero (es más preciso)
        SELECT idusuario INTO v_idusuario 
        FROM general.tbusuarios 
        WHERE correo = v_correo 
        LIMIT 1;

        -- Si no aparece por correo, buscamos por nombre completo
        IF v_idusuario IS NULL THEN
            SELECT idusuario INTO v_idusuario
            FROM general.tbusuarios
            WHERE upper(trim(nombres)) = v_nombres
              AND upper(trim(coalesce(apellidos,''))) = v_apellidos
            LIMIT 1;
        END IF;

        ------------------------------------------------------------------
        -- 2.3 CREACIÓN DE USUARIO (SOLO SI NO EXISTE)
        ------------------------------------------------------------------
        IF v_idusuario IS NULL THEN
            v_correo_final := v_correo;

            -- Si el correo es nulo o ya existe en otro usuario, generamos uno único
            IF v_correo_final IS NULL OR v_correo_final = '' OR EXISTS (SELECT 1 FROM general.tbusuarios WHERE correo = v_correo_final) THEN
                v_correo_final := 'doc' || floor(random()*1000000)::text || '@pendiente.edu.ec';
            END IF;

            INSERT INTO general.tbusuarios (
                identificador, nombres, apellidos, correo, telefono, idgenero, idinstitucion
            )
            VALUES (
                'DOC' || lpad(floor(random()*10000000)::text, 7, '0'),
                v_nombres, v_apellidos, v_correo_final, '0000000000', 1, 1
            )
            RETURNING idusuario INTO v_idusuario;
        END IF;

        ------------------------------------------------------------------
        -- 2.4 ASIGNATURA (UPSERT)
        ------------------------------------------------------------------
        SELECT idasignatura INTO v_idasignatura
        FROM academico.tbasignaturas
        WHERE upper(trim(asignatura)) = v_asignatura;

        IF v_idasignatura IS NULL THEN
            INSERT INTO academico.tbasignaturas (asignatura, semestre, estado)
            VALUES (v_asignatura, 1, true)
            RETURNING idasignatura INTO v_idasignatura;
        END IF;

        ------------------------------------------------------------------
        -- 2.5 PARALELO (UPSERT)
        ------------------------------------------------------------------
        SELECT idparalelo INTO v_idparalelo
        FROM academico.tbparalelos
        WHERE upper(trim(paralelo)) = v_paralelo;

        IF v_idparalelo IS NULL THEN
            INSERT INTO academico.tbparalelos (paralelo, estado)
            VALUES (v_paralelo, true)
            RETURNING idparalelo INTO v_idparalelo;
        END IF;

        ------------------------------------------------------------------
        -- 2.6 DOCENTE (VINCULACIÓN A ACADÉMICO)
        ------------------------------------------------------------------
        SELECT iddocente INTO v_iddocente
        FROM academico.tbdocentes
        WHERE idusuario = v_idusuario;

        IF v_iddocente IS NULL THEN
            INSERT INTO academico.tbdocentes (idusuario, estado)
            VALUES (v_idusuario, true)
            RETURNING iddocente INTO v_iddocente;
        END IF;

        ------------------------------------------------------------------
        -- 2.7 CLASE (VINCULACIÓN FINAL - SOPORTA VARIAS MATERIAS)
        ------------------------------------------------------------------
        -- El ON CONFLICT evita duplicar la misma materia/paralelo para el mismo docente
        INSERT INTO academico.tbclases (
            iddocente, idasignatura, idparalelo, idperiodo, estado
        )
        VALUES (
            v_iddocente, v_idasignatura, v_idparalelo, v_idperiodo, true
        )
        ON CONFLICT (iddocente, idasignatura, idparalelo, idperiodo)
        DO UPDATE SET estado = true;

        v_contador := v_contador + 1;
    END LOOP;

    p_mensaje := 'Proceso completado. Se procesaron ' || v_contador || ' registros.';
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    GET STACKED DIAGNOSTICS
        v_err_msg     = MESSAGE_TEXT,
        v_err_context = PG_EXCEPTION_CONTEXT;

    p_mensaje := 'Error en fila ' || (v_contador + 1) || ': ' || v_err_msg;
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict A2kcAN4qnMMU3viXkbma1SQ7CcFMQBe6sDaGaOajyKQREW9YGDHsuoLzvuDdb2c

