-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict WVRmAMjQF0UYodsouObM0wE8C2wJnmqgPBjFJmNAbz2hfqumLygvXRo75zzXtOA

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
-- Name: sp_in_carga_detalle_matricula(jsonb); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Variable para iterar el JSON
    rec jsonb;

    -- Variables extraídas del DTO
    v_identificador character varying;
    v_sexo character varying;
    v_asignatura character varying;
    v_semestre integer;
    v_paralelo character varying;

    -- Variables de la lógica
    v_idperiodo integer;
    v_idestudiante integer;
    v_idusuario integer;
    v_idmatricula integer;
    v_idasignatura integer;
    v_idparalelo integer;
    v_existe_detalle integer;
    v_id_limpio character varying(20);
    v_idgenero integer;
    v_contador integer := 0;
BEGIN
    p_exito := false;
    p_mensaje := '';

    -- 1. Obtener el Periodo Activo automáticamente (solo una vez por lote)
    v_idperiodo := academico.fn_sl_id_periodo_activo();
    IF v_idperiodo IS NULL THEN
        p_mensaje := 'Error: No hay un periodo activo configurado en el sistema.';
        p_exito := false; 
        RETURN;
    END IF;

    -- 2. Iterar sobre el array JSON de objetos EnrollmentDetailLoadDTO
    FOR rec IN SELECT * FROM jsonb_array_elements(p_json_data)
    LOOP
        -- Extraer los valores mapeados exactamente al DTO
        v_identificador := rec->>'identificador';
        v_sexo := rec->>'sexo';
        v_asignatura := rec->>'asignatura';
        v_semestre := (rec->>'semestre')::integer; -- Casteo explícito a entero
        v_paralelo := rec->>'paralelo';

        -- Limpieza de cédula
        v_id_limpio := TRIM(COALESCE(v_identificador, ''));

        IF v_id_limpio = '' THEN
            p_mensaje := 'Error: Identificador requerido en el registro ' || (v_contador + 1);
            p_exito := false;
            RETURN;
        END IF;

        -- 3. Buscar Usuario y Estudiante
        v_idestudiante := NULL; -- Limpiar variable en cada iteración
        v_idusuario := NULL;

        SELECT u.idusuario, e.idestudiante INTO v_idusuario, v_idestudiante 
        FROM academico.tbestudiantes e
        JOIN general.tbusuarios u ON e.idusuario = u.idusuario
        WHERE u.identificador = v_id_limpio AND e.estado = true;

        IF v_idestudiante IS NULL THEN
            p_mensaje := 'Error: El estudiante con identificador ' || v_id_limpio || ' no existe en la fila ' || (v_contador + 1) || '. Cargue el Excel de Estudiantes primero.'; 
            p_exito := false; 
            RETURN;
        END IF;

        --  3.1. ACTUALIZAR EL GÉNERO DEL USUARIO 
        IF upper(trim(COALESCE(v_sexo, ''))) LIKE 'F%' THEN
            v_idgenero := 1; 
        ELSIF upper(trim(COALESCE(v_sexo, ''))) LIKE 'M%' THEN
            v_idgenero := 2; 
        ELSE
            v_idgenero := 3; 
        END IF;

        UPDATE general.tbusuarios SET idgenero = v_idgenero WHERE idusuario = v_idusuario;

        -- 4. Cabecera de Matrícula: Buscar o Crear
        v_idmatricula := NULL; -- Limpiar
        
        SELECT idmatricula INTO v_idmatricula 
        FROM academico.tbmatriculas 
        WHERE idestudiante = v_idestudiante AND idperiodo = v_idperiodo;

        IF v_idmatricula IS NULL THEN
            INSERT INTO academico.tbmatriculas (fechainscripcion, estado, idperiodo, idestudiante)
            VALUES (CURRENT_DATE, true, v_idperiodo, v_idestudiante)
            RETURNING idmatricula INTO v_idmatricula;
        END IF;

        -- 5. Asignatura: Buscar o Crear al vuelo
        v_idasignatura := NULL; -- Limpiar
        
        SELECT idasignatura INTO v_idasignatura 
        FROM academico.tbasignaturas 
        WHERE lower(trim(asignatura)) = lower(trim(v_asignatura));

        IF v_idasignatura IS NULL THEN
            INSERT INTO academico.tbasignaturas (asignatura, semestre, estado)
            VALUES (upper(trim(v_asignatura)), COALESCE(v_semestre, 1), true) 
            RETURNING idasignatura INTO v_idasignatura;
        ELSE
            UPDATE academico.tbasignaturas 
            SET semestre = COALESCE(v_semestre, 1) 
            WHERE idasignatura = v_idasignatura;
        END IF;

        -- 6. Paralelo: Buscar o Crear al vuelo
        v_idparalelo := NULL; -- Limpiar

        SELECT idparalelo INTO v_idparalelo 
        FROM academico.tbparalelos 
        WHERE upper(trim(paralelo)) = upper(trim(v_paralelo));

        IF v_idparalelo IS NULL THEN
            INSERT INTO academico.tbparalelos (paralelo, estado) 
            VALUES (upper(trim(v_paralelo)), true) 
            RETURNING idparalelo INTO v_idparalelo;
        END IF;

        -- 7. Guardar Detalle de la Materia
        v_existe_detalle := 0;

        SELECT count(*) INTO v_existe_detalle FROM academico.tbdetallematricula 
        WHERE idmatricula = v_idmatricula AND idasignatura = v_idasignatura;

        IF v_existe_detalle = 0 THEN
            INSERT INTO academico.tbdetallematricula (estado, idparalelo, idmatricula, idasignatura)
            VALUES (true, v_idparalelo, v_idmatricula, v_idasignatura);
        ELSE
            UPDATE academico.tbdetallematricula 
            SET idparalelo = v_idparalelo, estado = true
            WHERE idmatricula = v_idmatricula AND idasignatura = v_idasignatura;
        END IF;

        v_contador := v_contador + 1;
    END LOOP;

    p_mensaje := 'Materia(s) procesada(s) exitosamente. Total registros: ' || v_contador;
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error BD en el registro ' || (v_contador + 1) || ': ' || SQLERRM; 
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WVRmAMjQF0UYodsouObM0wE8C2wJnmqgPBjFJmNAbz2hfqumLygvXRo75zzXtOA

